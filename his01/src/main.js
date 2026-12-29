import Vue from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import ElementUI from 'element-ui'
import 'element-ui/lib/theme-chalk/index.css'
//引入阿里图标矢量库
import './assets/font//iconfont.css'
import OnlyMessage from './myutil/onlyMsgbox.js'
import './permission'

import { Message } from 'element-ui'

//引入axios
import axios from 'axios'
//挂载axios
Vue.prototype.$http = axios
//设置根访问路径
axios.defaults.baseURL = "http://localhost:9000"


Vue.prototype.$message = OnlyMessage

Vue.config.productionTip = false
Vue.use(ElementUI)
new Vue({
  router,
  store,
  render: h => h(App)
}).$mount('#app')



