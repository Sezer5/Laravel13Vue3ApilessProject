<template>
  <div class="row my-5">
    <div class="col md-8">
      <Spinner :store="productStore" />
      <ProductList />
    </div>
  </div>
</template>

<script setup>
import { useProductsStore } from "@/stores/useProductsStore";
import { onMounted } from "vue";
import ProductList from "./products/ProductList.vue";
import Spinner from "./layouts/Spinner.vue";
// define stores varible

const productStore = useProductsStore();

//once the component is mounted we call the action

onMounted(() => productStore.fetchAllProducts());
</script>

<style scoped>
</style>