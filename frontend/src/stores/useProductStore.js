import axios from 'axios'
import { defineStore } from 'pinia'

export const useProductsStore = defineStore('products', {
  state: () => ({ 
    products:[],
    colors:[],
    isLoading:false,
   }),
  getters: {
    
  },
  actions: {
    async getAllProducts(){
        this.isLoading = true
        try {
            const response = await axios.get('http://127.0.0.1:8000/api/products')
            this.products = response.data.data
            this.colors = response.data.colors
            this.isLoading = false
        } catch (error) {
            console.log(error)
            this.isLoading = false
        }
    },
     async filterProducts(param,value,search=false){
        this.isLoading = true
        try {
            const response = await axios.get(`http://127.0.0.1:8000/api/products/${value}/${param}`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.isLoading = false
            if(search){
              this.filter = {
              param:"term",
              value:response.data.filter
              }
            }else{
              this.filter = {
              param,
              value:response.data.filter
              }
            }
        } catch (error) {
            console.log(error)
            this.isLoading = false
        }
    }
  },
})