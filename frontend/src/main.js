import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import './style.css'
import { setupEnglish } from './i18n/en'

createApp(App).use(router).mount('#app')
setupEnglish()
