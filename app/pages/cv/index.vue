<template>
  <CvProfileHeader />
</template>

<script setup>
const title = ref('Athinodoros - Curriculum Vitae');

useHead({
  // title: 'Athinodoros - Curriculum Vitae',
  titleTemplate: title.value,
  meta: [{
    name: 'description',
    content: 'Curriculum Vitae of Athinodoros Boudourakis. Created using Nuxt 3 and Tailwind CSS. This CV is a showcase of my skills, experience, and achievements in the field of software engineering.'
  }]
});
// useSeoMeta({
//   title: 'Athinodoros - Curriculum Vitae',
//   ogTitle: 'Athinodoros - Curriculum Vitae',
//   description: 'Curriculum Vitae of Athinodoros Boudourakis. Created using Nuxt 3 and Tailwind CSS. This CV is a showcase of my skills, experience, and achievements in the field of software engineering.',
//   ogDescription: 'Curriculum Vitae of Athinodoros Boudourakis. Created using Nuxt 3 and Tailwind CSS. This CV is a showcase of my skills, experience, and achievements in the field of software engineering.',
//   ogImage: '/og-image.png',
// })
</script>