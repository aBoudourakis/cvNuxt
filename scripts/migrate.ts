import mariadb, {type Connection} from 'mariadb';
import {createHash} from 'node:crypto';
import {readdir, readFile} from 'node:fs/promises';
import path from 'node:path';

const MIGRATIONS_DIR = path.resolve(import.meta.dirname, '../db/migrations');
const MIGRATION_NAME = /^\d{3}_[a-z0-9_-]+\.sql$/; // e.g. 001_cv_content.sql

interface MigrationFile {
	version: string;   // the file name, used as the key in schema_migrations
	sql: string;
	checksum: string;  // SHA-256 of the contents, hex
}

async function readMigrationFiles(): Promise<MigrationFile[]> {
	const entries = await readdir(MIGRATIONS_DIR);

	const ignored = entries.filter((name) => name.endsWith('.sql') && !MIGRATION_NAME.test(name));
	for (const name of ignored) {
		console.warn(`⚠ Ignoring ${name}: name must look like 003_short_description.sql`);
	}

	const names = entries.filter((name) => MIGRATION_NAME.test(name)).sort();

	return Promise.all(
		names.map(async (version) => {
			const sql = await readFile(path.join(MIGRATIONS_DIR, version), 'utf8');
			const checksum = createHash('sha256').update(sql).digest('hex');
			return {version, sql, checksum};
		}),
	);
}

interface AppliedMigration {
	version: string;
	checksum: string;
	applied_at: Date;
}

function findPending(files: MigrationFile[], applied: AppliedMigration[]): MigrationFile[] {
	const filesByVersion = new Map(files.map((file) => [file.version, file]));
	const problems: string[] = [];

	for (const row of applied) {
		const file = filesByVersion.get(row.version);
		if (!file) {
			problems.push(`${row.version} was applied on ${row.applied_at.toISOString()} but the file no longer exists.`);
		} else if (file.checksum !== row.checksum) {
			problems.push(`${row.version} has been edited since it was applied. Revert it and add a new migration instead.`);
		}
	}

	const appliedVersions = new Set(applied.map((row) => row.version));
	const pending = files.filter((file) => !appliedVersions.has(file.version));

	const lastApplied = applied.at(-1)?.version;
	for (const file of pending) {
		if (lastApplied && file.version < lastApplied) {
			problems.push(`${file.version} is new but sorts before ${lastApplied}, which is already applied. Renumber it.`);
		}
	}

	if (problems.length > 0) {
		throw new Error(`Migrations are inconsistent:\n  - ${problems.join('\n  - ')}`);
	}
	return pending;
}

const LOCK_NAME = 'mariadbcv:migrations';

async function applyMigration(conn: Connection, file: MigrationFile): Promise<number> {
	const started = performance.now();
	try {
		await conn.query(file.sql);
	} catch (error) {
		const reason = error instanceof Error ? error.message : String(error);
		throw new Error(
			`${file.version} failed: ${reason}\n` +
			'  Statements before the failing one may already be applied (CREATE/ALTER commit implicitly).\n' +
			'  Check the schema, undo or finish those changes by hand, fix the file, then run again.',
		);
	}
	const ms = Math.round(performance.now() - started);
	await conn.query(
		'INSERT INTO schema_migrations (version, checksum, execution_ms) VALUES (?, ?, ?)',
		[file.version, file.checksum, ms],
	);
	return ms;
}

const SEEDS_DIR = path.resolve(import.meta.dirname, '../db/seed');
const SEED_NAME = /^\d{2}_[a-z0-9_-]+\.sql$/; // e.g. 01_profile.sql

async function ensureTrackingTable(conn: Connection): Promise<void> {
	await conn.query(`
      CREATE TABLE IF NOT EXISTS schema_migrations
      (
          version      VARCHAR(255) NOT NULL,
          checksum     CHAR(64)     NOT NULL,
          applied_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
          execution_ms INT UNSIGNED NOT NULL,
          PRIMARY KEY (version)
      ) ENGINE = InnoDB
        DEFAULT CHARSET = utf8mb4
        COLLATE = utf8mb4_uca1400_ai_ci
	`);
}

async function migrate(conn: Connection): Promise<void> {
	await ensureTrackingTable(conn);
	const applied = await conn.query<AppliedMigration[]>(
		'SELECT version, checksum, applied_at FROM schema_migrations ORDER BY version',
	);
	const pending = findPending(await readMigrationFiles(), applied);

	if (pending.length === 0) console.log('✔ Migrations: up to date.');
	for (const file of pending) {
		const ms = await applyMigration(conn, file);
		console.log(`✔ ${file.version} (${ms} ms)`);
	}
}

async function runSeeds(conn: Connection): Promise<void> {
	const names = (await readdir(SEEDS_DIR)).filter((name) => SEED_NAME.test(name)).sort();
	for (const name of names) {
		const sql = await readFile(path.join(SEEDS_DIR, name), 'utf8');
		const started = performance.now();
		try {
			await conn.query(sql);
		} catch (error) {
			await conn.query('ROLLBACK').catch(() => {
			}); // undo this file's half-finished transaction
			const reason = error instanceof Error ? error.message : String(error);
			throw new Error(`${name} failed and was rolled back: ${reason}`);
		}
		console.log(`✔ ${name} (${Math.round(performance.now() - started)} ms)`);
	}
}

async function resetDatabase(conn: Connection): Promise<void> {
	const host = process.env.DB_HOST ?? '127.0.0.1';
	if (!['127.0.0.1', 'localhost'].includes(host)) {
		throw new Error(`Refusing to reset the database on ${host}: db:reset is for local development only.`);
	}
	const tables = await conn.query<{ name: string }[]>(
		'SELECT table_name AS name FROM information_schema.tables WHERE table_schema = DATABASE()',
	);
	await conn.query('SET FOREIGN_KEY_CHECKS = 0'); // drop in any order, despite foreign keys
	try {
		for (const {name} of tables) {
			await conn.query(`DROP TABLE ${conn.escapeId(name)}`);
		}
	} finally {
		await conn.query('SET FOREIGN_KEY_CHECKS = 1');
	}
	console.log(`✔ Dropped ${tables.length} tables.`);
}

const COMMANDS = ['migrate', 'seed', 'reset'] as const;
type Command = (typeof COMMANDS)[number];

const command = (process.argv[2] ?? 'migrate') as Command;
if (!COMMANDS.includes(command)) {
	console.error(`Unknown command "${command}". Use one of: ${COMMANDS.join(', ')}`);
	process.exit(1);
}

const conn = await mariadb.createConnection({
	host: process.env.DB_HOST ?? '127.0.0.1',
	port: Number(process.env.DB_PORT ?? 3306),
	user: process.env.DB_MIGRATOR_USER ?? 'migrator',
	password: process.env.DB_MIGRATOR_PASSWORD,
	database: process.env.DB_NAME,
	multipleStatements: true, // migration and seed files hold many statements
});

try {
	const [{locked}] = await conn.query<{ locked: number | bigint | null }[]>(
		'SELECT GET_LOCK(?, 10) AS locked', [LOCK_NAME],
	);
	if (Number(locked) !== 1) {
		throw new Error('Another run holds the lock. Try again in a moment.');
	}

	try {
		if (command === 'reset') await resetDatabase(conn);
		await migrate(conn);
		if (command === 'seed' || command === 'reset') await runSeeds(conn);
	} finally {
		await conn.query('SELECT RELEASE_LOCK(?)', [LOCK_NAME]);
	}
} catch (error) {
	console.error(error instanceof Error ? error.message : error);
	process.exitCode = 1;
} finally {
	await conn.end();
}