<template>
  <div class="mb-3">
    <h6>Colors</h6>
    <hr />
    <ul class="nav d-flex flex-column">
      <li
        class="nav-item mb-1"
        v-for="colors in productsStore.colors"
        :key="colors.id"
      >
        <button
          class="btn btn-sm btn-link text-dark"
          @click="productsStore.filterProducts('color', colors.slug)"
        >
          {{ colors.name }}
        </button>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { useProductsStore } from "@/stores/useProductStore";

const productsStore = useProductsStore();
</script>

<style scoped>
</style>