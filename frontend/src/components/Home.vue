<template>
  <div class="d-flex justify-content-between mt-3">
    <Spinner :store="productStore" />
    <Sidebar />
    <ProductList />
  </div>
</template>

<script setup>
import { useProductsStore } from "@/stores/useProductStore";
import ProductList from "./product/ProductList.vue";
import { onMounted } from "vue";
import Spinner from "./layouts/Spinner.vue";
import Sidebar from "./layouts/Sidebar.vue";

const productStore = useProductsStore();

onMounted(() => productStore.getAllProducts());
</script>

<style scoped>
</style>