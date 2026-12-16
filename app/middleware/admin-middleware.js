export default defineNuxtRouteMiddleware((to, from) => {
  console.log('Admin Middleware: Navigating from', from.fullPath, 'to', to.fullPath);
});