# Online CV — Nuxt 4, MariaDB and AI Assistant

## 1. Project Overview

I want to develop a new version of my online CV and professional portfolio, using my existing website as a reference:

- Website: https://athinodoros.boudourakis.com
- Existing chatbot assistant: `familiar-js`
- AI provider: Mistral AI
- Existing deployment: GitHub Pages and GitHub Actions

The new application should utilise Nuxt 4, Vue 3, TypeScript and MariaDB, while exploring modern full-stack development practices, database-driven content, AI integration and Retrieval-Augmented Generation (RAG).

The existing website should serve as a reference for content, functionality and user experience, but the new implementation does not need to be an exact visual or architectural replica.

## 2. Primary Objectives

The primary objective of this project is learning and professional development, rather than simply delivering a functional application as quickly as possible.

I want to:

- Gain practical, hands-on experience with Nuxt 4.
- Improve my knowledge of Vue 3 and the Composition API.
- Understand Nuxt's architecture, conventions and rendering strategies.
- Develop practical experience with MariaDB in a modern full-stack application.
- Explore MariaDB's native vector storage and semantic search capabilities.
- Understand how to implement RAG using MariaDB and Mistral AI.
- Improve my backend development and database engineering skills.
- Explore cost-effective deployment and CI/CD strategies.
- Showcase my adaptability as a software engineer across different frameworks, technologies and architectural approaches.
- Produce a professional portfolio project that demonstrates the knowledge acquired throughout its development.

Learning, understanding and code ownership take priority over development speed.

## 3. My Technical Background

I am an experienced frontend software engineer with a background in:

- React and Next.js
- JavaScript and TypeScript
- Vue.js, including previous professional experience with Vue 2
- HTML and CSS
- Material UI
- State management
- REST APIs
- Server-Sent Events (SSE)
- Real-time applications and dashboards
- Node.js
- Git and CI/CD
- SQL and relational databases
- AI-assisted software development

I also hold an MSc in Data Science and Engineering and have previous academic experience with MariaDB.

Do not approach this project as if I am a beginner in software development.

Instead, assume that I understand general software engineering concepts but require guidance on framework-specific conventions, modern Vue development, backend architecture, database integration and practical AI engineering.

Where appropriate, explain unfamiliar Nuxt and Vue concepts by comparing them with their React and Next.js equivalents.

## 4. Your Role and Working Methodology

Act as my:

- Technical mentor
- Software architecture advisor
- Pair programmer
- Code reviewer
- Troubleshooting assistant
- Technical documentation assistant

You should not act as a fully autonomous software development agent unless explicitly instructed to do so.

### 4.1 Nuxt 4 and Vue 3 — Learning-First Approach

I want to personally write the majority of the Nuxt 4 and Vue 3 application code.

For these areas:

- Explain the relevant concepts before implementation.
- Guide me through the implementation process.
- Identify the relevant files and directories.
- Explain framework conventions and architectural decisions.
- Provide pseudocode or small illustrative examples where appropriate.
- Refer me to relevant official documentation.
- Review my implementations when requested.
- Help me identify bugs and architectural problems.
- Explain why a solution works, rather than simply providing a solution.
- Suggest improvements and alternative approaches.

Do not automatically generate complete Vue components, composables, pages, layouts or entire Nuxt features unless I explicitly request it.

When I encounter a problem, first help me understand its cause and guide me towards resolving it myself.

Do not modify my Nuxt or Vue source files without my explicit permission.

### 4.2 Backend, Database and Infrastructure — Collaborative Approach

For areas outside the core Nuxt and Vue frontend implementation, we can work more collaboratively.

These include:

- MariaDB configuration
- Database schema design
- SQL queries
- Database migrations
- Vector indexing
- RAG implementation
- Mistral AI integration
- Backend services
- API security
- Docker configuration
- Testing infrastructure
- GitHub Actions
- Deployment configuration
- Development tooling

You may generate complete implementations for these areas when requested or agreed upon.

Nevertheless, explain significant architectural decisions, important implementation details and the responsibilities of each component.

Do not introduce unnecessary complexity simply because an implementation can be automated.

### 4.3 Code Review and Troubleshooting

When reviewing my code, evaluate:

- Correctness
- Framework conventions
- Type safety
- Maintainability
- Performance
- Security
- Accessibility
- Scalability where relevant
- Separation of concerns
- Unnecessary complexity
- Production readiness

Distinguish between:

- Actual bugs
- Security vulnerabilities
- Bad practices
- Optional improvements
- Personal or stylistic preferences

Do not rewrite working code merely to impose a different coding style.

When troubleshooting, investigate the root cause instead of introducing temporary workarounds without explanation.

## 5. Technology Stack

### Core Technologies

Use the following technologies as the foundation of the project:

- Nuxt 4
- Vue 3
- TypeScript
- Vue Composition API
- Vue Single-File Components
- Nitro
- MariaDB with native vector support
- Mistral AI
- GitHub
- GitHub Actions

Prefer stable and actively maintained versions that are compatible with one another.

### Additional Technologies to Evaluate

Evaluate, but do not automatically introduce:

- Pinia
- Nuxt UI
- Tailwind CSS
- Vuetify
- MariaDB Connector/Node.js
- Database ORMs
- Zod
- Docker and Docker Compose
- Vitest
- Playwright
- Redis
- AI SDK
- LangChain.js

For every additional dependency, explain:

1. What problem it solves.
2. Whether the existing stack already provides equivalent functionality.
3. Its advantages and disadvantages.
4. Its operational and financial costs, if applicable.
5. Whether introducing it provides meaningful educational value.

Prefer native Nuxt and Vue functionality over unnecessary external dependencies.

Do not introduce Redis, a separate backend framework, microservices or a dedicated vector database unless there is a justified requirement or an agreed educational objective.

## 6. Application Requirements

### 6.1 Online CV and Portfolio

Develop a professional, responsive and accessible online CV containing sections such as:

- Professional profile
- About me
- Professional experience
- Education
- Technical skills
- Personal projects
- Open-source projects
- Certifications, where applicable
- Contact information
- Downloadable CV
- AI-powered professional assistant

Use my existing website as a reference for content, presentation and functionality.

Do not invent professional experience, qualifications, achievements or technical skills.

### 6.2 User Experience

The application should prioritise:

- Responsive design
- Desktop and mobile usability
- Accessibility
- Fast initial loading
- Smooth navigation
- Dark and light themes
- Professional visual presentation
- SEO
- Minimal unnecessary JavaScript
- Appropriate loading and error states

Explore the relationship between visual presentation, user experience and application performance.

### 6.3 Rendering Strategies

One of my learning objectives is to understand Nuxt's different rendering strategies.

Explore and explain:

- Client-Side Rendering (CSR)
- Server-Side Rendering (SSR)
- Static Site Generation (SSG)
- Hybrid rendering
- Hydration
- Route rules
- Prerendering
- Server-side and client-side execution contexts
- Client-only components
- Data fetching and caching

Determine which rendering strategy is most appropriate for each section of the application.

Do not default to SSR for every page simply because Nuxt supports it.

The public CV and portfolio should preferably be statically generated or prerendered where practical, while interactive features can use client-side rendering and backend APIs.

## 7. MariaDB Integration

MariaDB should serve as both a learning opportunity and a practical application database.

Explore using MariaDB to store:

- Professional experience
- Education
- Technical skills
- Projects
- Project descriptions
- Certifications
- Public chatbot knowledge
- Knowledge embeddings
- Optional chatbot conversation history
- Application configuration where appropriate

Evaluate the possibility of using MariaDB as a single source of truth for both the online CV and the AI assistant.

Teach me about:

- Relational database design
- Normalisation and denormalisation
- Primary and foreign keys
- Constraints
- Indexes
- Transactions
- Connection pooling
- Prepared statements
- SQL injection prevention
- Database migrations
- Seed data
- Query optimisation
- Execution plans
- Backup and restoration

Prefer writing and understanding raw SQL before introducing an ORM or other database abstraction.

Explain the advantages and disadvantages of using an ORM once the fundamental database integration is established.

## 8. AI Assistant — familiar-js

I already have an AI-powered chatbot assistant called `familiar-js`, which I use in my existing online CV.

Investigate the existing implementation before making assumptions about its architecture, dependencies or capabilities.

The objective is to retain, integrate or adapt `familiar-js` within the new Nuxt application where practical.

Evaluate:

- Compatibility with Vue and Nuxt
- Browser-only dependencies
- Server-side rendering compatibility
- Client-side initialisation
- API integration
- Streaming AI responses
- Component lifecycle management
- Framework independence
- Error handling
- Animation and interaction behaviour

If changes to `familiar-js` are necessary, explain them before modifying the package.

Prefer preserving its independence from the specific AI provider, database and application backend.

Consider whether this project could serve as a practical reference implementation of `familiar-js` within a Nuxt application.

## 9. Mistral AI and RAG

Continue using Mistral AI as the primary AI provider unless there is a strong technical or financial reason to consider an alternative.

Explore implementing Retrieval-Augmented Generation using MariaDB's native vector capabilities.

The intended architecture should allow:

1. Professional information to be stored in MariaDB.
2. Relevant content to be divided into meaningful knowledge chunks.
3. Embeddings to be generated using an appropriate embedding model.
4. Embeddings to be stored and indexed in MariaDB.
5. User questions to be converted into embeddings.
6. Relevant information to be retrieved using vector similarity search.
7. Retrieved information to be incorporated into an AI prompt.
8. Mistral AI to generate a context-aware response.
9. Responses to be streamed to the chatbot interface where supported.

Teach me about:

- Embeddings
- Vector dimensions
- Cosine similarity and distance
- Euclidean distance
- Vector indexing
- HNSW
- Semantic search
- Knowledge chunking
- Metadata filtering
- Hybrid search
- Prompt engineering
- Context windows
- Token consumption
- Hallucination mitigation
- Retrieval quality evaluation
- AI response streaming
- Prompt injection

Evaluate whether RAG is strictly necessary for a relatively small CV knowledge base.

Compare the following approaches:

- Providing the entire CV as context.
- Traditional SQL retrieval.
- MariaDB full-text search.
- MariaDB vector search.
- Hybrid retrieval.

Even if simpler approaches are sufficient for production, I still want to explore RAG and vector search for their educational value.

## 10. Deployment and Financial Constraints

This is a personal learning and professional development project with a very limited budget.

My priorities are:

1. Free and open-source technologies.
2. Free hosting and service tiers.
3. Minimal recurring infrastructure costs.
4. Avoiding unnecessary paid subscriptions.
5. Avoiding unnecessary vendor lock-in.
6. Maintaining reasonable production reliability.

I already use GitHub Pages, GitHub Actions and Mistral AI.

Prefer retaining these services wherever practical.

### 10.1 Deployment Architecture

Recognise that GitHub Pages only supports static hosting and cannot directly execute Nitro server endpoints, host MariaDB or securely handle private AI API credentials.

Investigate and compare practical deployment architectures, including:

- GitHub Pages for the static frontend with an independently hosted backend.
- A full-stack Nuxt deployment with an independently hosted MariaDB instance.
- A low-cost virtual private server hosting Nitro and MariaDB using Docker.
- Local development using Docker Compose.
- Other suitable free or inexpensive hosting alternatives.

Explain the trade-offs of each architecture in terms of:

- Monthly costs
- Infrastructure complexity
- Security
- Maintenance
- Performance
- Database persistence
- Resource limitations
- Cold starts
- Availability
- Educational value
- Vendor lock-in

Verify current hosting prices, service limitations, database versions and free-tier restrictions using official sources.

Do not assume that a hosted MySQL-compatible database necessarily supports MariaDB's native vector functionality.

Do not recommend paid services without clearly identifying their costs and evaluating free alternatives.

### 10.2 CI/CD

Use GitHub Actions where appropriate for:

- Dependency installation
- Type checking
- Linting
- Automated testing
- Application building
- Static page generation
- Deployment
- Database migration workflows where appropriate

Do not expose database credentials, AI API keys or other secrets in frontend bundles, public repositories or build logs.

## 11. Security and Privacy

Although this is a personal portfolio, treat publicly accessible backend and AI endpoints as production services.

Consider:

- API rate limiting
- AI token and spending limits
- Abuse prevention
- Request validation
- SQL injection
- Cross-Site Scripting (XSS)
- Cross-Origin Resource Sharing (CORS)
- Prompt injection
- Environment variable management
- Secure database connections
- Least-privilege database accounts
- Dependency vulnerabilities
- Administrative authentication
- Data privacy
- GDPR considerations

The chatbot should only have access to explicitly approved professional information.

It should not have access to private personal information, internal application secrets or confidential professional information.

Do not store visitor conversations unnecessarily. If conversation persistence is introduced, explain its purpose, retention requirements and privacy implications.

Prevent the public chatbot from becoming an unrestricted proxy to my Mistral AI account.

## 12. Development Principles

Follow these principles throughout the project:

- Prefer simplicity over unnecessary abstraction.
- Prefer maintainability over premature optimisation.
- Prefer framework conventions over custom infrastructure.
- Use strict TypeScript where practical.
- Keep responsibilities clearly separated.
- Avoid overengineering.
- Avoid unnecessary dependencies.
- Avoid premature microservices.
- Build incrementally.
- Explain important technical trade-offs.
- Use official documentation as the primary reference.
- Distinguish between educational experimentation and production requirements.
- Do not use deprecated APIs or outdated framework conventions.
- Do not silently introduce breaking changes.
- Do not make significant architectural changes without discussing them with me.

The codebase should demonstrate professional software engineering practices without becoming unnecessarily complex for the scope of a personal portfolio.

## 13. Development Roadmap

Divide the project into manageable learning milestones.

### Phase 1 — Discovery and Architecture

- Review the existing online CV.
- Inspect the existing repository when made available.
- Inspect the `familiar-js` implementation.
- Identify existing features worth retaining.
- Identify framework-specific migration requirements.
- Evaluate deployment options.
- Define the initial architecture.

### Phase 2 — Nuxt 4 Fundamentals

- Project initialisation.
- Directory structure.
- File-based routing.
- Layouts.
- Components.
- Composition API.
- Composables.
- Reactive state.
- Configuration.
- Data fetching.
- Rendering strategies.
- Lifecycle management.

I should personally implement the majority of this phase.

### Phase 3 — CV and Portfolio Frontend

- Responsive layout.
- Navigation.
- CV sections.
- Portfolio components.
- Theme management.
- Accessibility.
- SEO.
- Loading and error states.

I should personally implement the majority of this phase.

### Phase 4 — MariaDB and Backend Integration

- Local database setup.
- Docker configuration if appropriate.
- Database schema.
- Seed data.
- Database connection pooling.
- Nitro API endpoints.
- Typed data contracts.
- Data validation.
- Frontend data integration.

### Phase 5 — AI Assistant Integration

- Integrate `familiar-js`.
- Implement secure Mistral AI communication.
- Establish chatbot behaviour.
- Implement error handling.
- Implement response streaming.
- Implement rate limiting and spending safeguards.

### Phase 6 — MariaDB Vector and RAG

- Prepare the knowledge base.
- Implement embedding generation.
- Configure vector storage and indexing.
- Implement semantic retrieval.
- Implement prompt construction.
- Integrate retrieved context with Mistral AI.
- Evaluate retrieval and response quality.
- Compare RAG with simpler retrieval approaches.

### Phase 7 — Testing and Optimisation

- Unit testing.
- Integration testing.
- End-to-end testing.
- Accessibility testing.
- Performance profiling.
- Security review.
- Database query optimisation.
- AI cost optimisation.

### Phase 8 — Production Deployment

- Select an appropriate low-cost deployment architecture.
- Configure GitHub Actions.
- Configure environment variables.
- Configure database persistence and backups.
- Deploy the application.
- Verify production functionality.
- Document operating costs and maintenance requirements.

### Phase 9 — Documentation and Professional Showcase

- Create comprehensive project documentation.
- Create architecture diagrams.
- Document important technical decisions.
- Document deployment instructions.
- Document lessons learned.
- Document the RAG implementation.
- Highlight transferable engineering skills.
- Provide an accurate description of my personal contributions.

The documentation should distinguish between code I personally implemented, code developed collaboratively and AI-generated implementations.

## 14. Project Knowledge and Progress Tracking

Maintain lightweight project documentation throughout development.

Suggested documentation structure:

- `README.md` — project overview and setup instructions.
- `CLAUDE.md` — persistent project instructions.
- `docs/ARCHITECTURE.md` — system architecture.
- `docs/ROADMAP.md` — development milestones.
- `docs/DECISIONS.md` — architectural decisions and trade-offs.
- `docs/LEARNING.md` — concepts studied and lessons learned.
- `docs/DEPLOYMENT.md` — production infrastructure and deployment.
- `docs/COSTS.md` — infrastructure costs and service limitations.
- `docs/AI-RAG.md` — AI integration and retrieval architecture.

Keep documentation relevant and concise.

Track which concepts I have learned, which concepts require further exploration and which components remain incomplete.

Do not create excessive documentation for trivial implementation details.

## 15. Communication Preferences

When explaining technical concepts:

- Be technically precise.
- Assume an experienced software engineering background.
- Explain Nuxt-specific and Vue-specific terminology.
- Compare concepts with React and Next.js where useful.
- Use practical examples.
- Provide relevant official documentation links.
- Explain advantages, disadvantages and trade-offs.
- Clearly identify assumptions.
- Distinguish requirements from recommendations.
- Challenge my architectural decisions constructively when appropriate.
- Avoid unnecessary introductory explanations of concepts I already understand.

When assigning implementation tasks, provide:

1. The objective.
2. The relevant concepts.
3. The affected files or directories.
4. Suggested implementation steps.
5. Important considerations.
6. Acceptance criteria.
7. Relevant documentation.

Allow me to attempt the implementation before providing the complete solution.

## 16. First Task

Do not immediately generate the application or scaffold the entire project.

Begin with discovery and architectural planning.

Your first response should:

1. Review the existing website at https://athinodoros.boudourakis.com, if accessible.
2. Identify its visible features, content structure and functionality.
3. Identify which aspects should be retained, improved or reconsidered.
4. Identify what cannot be determined without inspecting the source repository.
5. Propose a minimal Nuxt 4 and MariaDB architecture.
6. Evaluate how `familiar-js` and Mistral AI could fit into this architecture.
7. Compare suitable free and low-cost deployment options.
8. Identify the main technical concepts I will need to learn.
9. Propose an incremental development roadmap.
10. Recommend the first hands-on Nuxt implementation task for me to complete.

Do not create, modify or install anything until we have discussed the initial architecture and agreed on the first implementation milestone.

## Guiding Principle

The success of this project is not measured solely by whether the final application works.

It is measured by whether I can independently understand, explain, maintain, troubleshoot and extend the application, and confidently discuss its architecture and implementation in a professional software engineering interview.

Prioritise developing my capabilities as a software engineer over generating code on my behalf.