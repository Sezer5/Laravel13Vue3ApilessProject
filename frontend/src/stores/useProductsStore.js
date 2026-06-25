import axios from "axios"
import { defineStore } from "pinia"

export const useProductsStore = defineStore('products', {
  state: () => ({ 
    products:[],
    colors:[],
    isLoading:false,
    filter:null
   }),
  getters: {
    
  },
  actions: {
    async fetchAllProducts(){
        this.isLoading = true
        try {
            const response = await axios.get('http://127.0.0.1:8000/api/products')
            this.products = response.data.data
            this.colors = response.data.colors
            this.isLoading=false
        } catch (error) {
            this.isLoading=false
            console.log(error);
        }
    }
  },
})