import {HttpManager} from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'

// 填写自己的Apk Key
const  apiKey = 'DQEDADLbdL9YNEkbU2y3tFK7OM14rclbZOzYzSk4qPcGkpNAhk3ZZxv4R+4Ky/QRXLdRdMGDsxKzhSYKcIeWUm/ZgwjAmeK1Zzt8fA=='
//获取IP信息
export function getMyIP(){
  return HttpManager.getInstance()
    .request({url:'http://checkip.amazonaws.com/'})
}
// 获取经纬度信息和城市信息
export function getLocation(ip:string){
  return HttpManager.getInstance()
    .request({
      url:'https://openlocation-drcn.platform.dbankcloud.com/networklocation/v1/ipLocation',
      method:RequestMethod.POST,
      header:{
        'Authorization':`Bearer ${apiKey}`,
        'Content-Type':'application/json',
        'x-forwarded-for':`${ip}`
      },
      extraData:{
        ip:ip
      }
    })
}
export function  getlatlng(locationName:string){
  return HttpManager.getInstance()
    .request({
      url:`https://siteapi.cloud.huawei.com/mapApi/v1/siteService/geocode`,
      method:RequestMethod.POST,
      header:{
        'Authorization':`Bearer ${apiKey}`,
        'Content-Type':'application/json',
      },
      extraData:{
        address:locationName
      }
    })

}