// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  modules: ['@nuxt/ui'],
  colorMode: { preference: 'system', fallback: 'dark' },
  css: ['~/assets/css/main.css'],
  fonts: {
    families: [
      { name: 'Cinzel', provider: 'google', weights: [400, 500, 600, 700, 800, 900] },
      { name: 'Roboto', provider: 'google', weights: [400, 500, 700] }
    ]
  }
})
