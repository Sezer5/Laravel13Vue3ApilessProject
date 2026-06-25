<template>
  <div class="row">
    <ProductListItem
      v-for="product in productsStore.products"
      :key="product.id"
      :product="product"
    />
  </div>
</template>

<script setup>
import { useProductsStore } from "@/stores/useProductsStore";
import ProductListItem from "./ProductListItem.vue";

const productsStore = useProductsStore();
</script>

<style scoped>
</style>