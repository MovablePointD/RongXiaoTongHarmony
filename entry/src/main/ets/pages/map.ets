import router from '@ohos.router'
import { baseUrl } from '../api/BaseData'

@Entry
@Component
struct Map {
  // web控制器
  controller: WebController = new WebController()
  // 访问地址
  mapUrl: string = ''
  @State param:any=''
  @State location: any = {
    lat: 22,
    lng: 22 }

  async aboutToAppear() {
    this.param = router.getParams()['param']

  }

  build() {
    Column() {
      Column(){
        Row(){
          Image($r('app.media.return'))
            .width('12%')
            .height('70%')
            .objectFit(ImageFit.Contain)
            .onClick(e=>{
              router.back()
            })
          Text('地图')
            .fontColor(Color.Black)
            .fontSize(20)
            .margin({left:10})
        }
        .height('5%')
        .width('100%')
        .backgroundColor(Color.White)
      }
      Web({ src: `${baseUrl}/map.html?olat=${this.param.olat}&olng=${this.param.olng}&dlat=${this.param.dlat}&dlng=${this.param.dlng}`, controller: this.controller })
        .height('95%')
        .width('100%')
    }
    .height('100%')
    .width('100%')

  }
}