<template>
  <div class="flex flex-col min-h-dvh">
    <LayoutCVHeader/>
    <main class="flex-1">
      <slot/>
    </main>
    <LayoutCVFooter/>
  </div>
</template>