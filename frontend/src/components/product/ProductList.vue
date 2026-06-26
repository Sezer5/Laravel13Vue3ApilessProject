<template>
  <div class="row col-md-8">
    <div class="d-flex justify-content-around flex-wrap">
      <ProductListItem
        v-for="product in productsStore.products.slice(0, data.productsToShow)"
        :key="product.id"
        :product="product"
      />
    </div>
    <div class="d-flex justify-content-center w-100 mt-3 mb-3">
      <button
        class="btn btn-secondary"
        v-if="data.productsToShow < productsStore.products.length"
        @click="loadMoreProducts"
      >
        <i class="bi bi-arrow-repeat"></i>Load More
      </button>
    </div>
  </div>
</template>

<script setup>
import { useProductsStore } from "@/stores/useProductStore";
import ProductListItem from "./ProductListItem.vue";
import { reactive } from "vue";

const productsStore = useProductsStore();

// define how many products to show in homePage

const data = reactive({
  productsToShow: 6,
});

// define the funtion to load more products

const loadMoreProducts = () => {
  if (data.productsToShow < productsStore.products.length) {
    data.productsToShow += 6;
  } else {
    return;
  }
};
</script>

<style scoped>
</style>