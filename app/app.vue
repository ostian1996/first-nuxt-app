<template>
  <div>
    <h1>Bonjour je m'appelle Ostian Stéphane, Ing DevOps et Fullstack Dev</h1>
    <p>GOD's bless</p>
    <p>Hello test V.1.2.3</p>
    <p>Another verison of my app</p>
    <p>Bind mount continue de marcher</p>
    <p>Pas besoin de rebuilder</p>
    <p>{{ runtimeConfig.public.appEnv }}</p>
  </div>
</template>

<script lang="ts" setup>
const runtimeConfig = useRuntimeConfig()
console.log(runtimeConfig.public.appEnv)
</script>
 