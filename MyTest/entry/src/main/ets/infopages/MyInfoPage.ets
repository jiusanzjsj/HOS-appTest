import { router } from '@kit.ArkUI';
import { UserClass } from '../model/UserClass';
import { MyListView } from '../view/MyListView';
import { ToDoList } from '../view/ToDoList';

@Entry
@Component
struct MyInfoPage {
  @State currentTab: number = 2
  @State passWord:string=''
  @State userName: string='';
  @Provide('userInfoStack') userInfoStack: NavPathStack = new NavPathStack();

  @Builder
  pageMap(name:string){
    if(name == 'ToDoList'){
      ToDoList()
    }
  }

  aboutToAppear(): void {
    //接受跳转参数
    const param = router.getParams() as UserClass;
    this.userName = param.name;

    console.log('接受的用户名为：'+this.userName)
  }

  build() {
    Navigation(this.userInfoStack){
      Column(){
        Row(){
          Image($r('app.media.ic_account'))
            .width(60)
            .height(60)
            .margin(20)

          Column(){
            Text('VIP888')//this.userName调取不了
              .fontColor(Color.Black)
              .fontSize(25)
              .fontWeight(400)

            Text('罗贵斌@szpu.edu.cn')
              .fontSize(17)
              .margin(10)
          }

        }.width('90%')
        .height(100)
        .borderRadius(15)
        .backgroundColor(Color.White)
        .margin(20)

        MyListView()

        Button('退出登录')
          .width('70%')
          .height(40)
          .fontSize(20)
          .margin(30)
          .onClick( ()=>{
            router.pushUrl({
              url:'pages/Index'
            })
          } )
        //底部导航
        Column() {
          Row() {
            // 首页
            Column() {
              Image($r(this.currentTab === 0 ? 'app.media.taobao_mdi_home_icon':'app.media.taobao_mdi_home_gray_icon'))
                .width(24)
                .height(24)
                .margin({ bottom: 4 })
              Text('首页')
                .fontSize(12)
                .fontColor(this.currentTab === 0 ? '#0891b2' : '#666666')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Center)
            .padding({ top: 10, bottom: 10 })
            .onClick(() => {
              this.currentTab = 0
              router.pushUrl({
                url:'view/login',
              })
            })

            // 购物车
            Column() {
              Image($r(this.currentTab === 1 ? 'app.media.taobao_mdi_cart_icon':'app.media.taobao_mdi_cart_gray_icon'))
                .width(24)
                .height(24)
                .margin({ bottom: 4 })
              Text('购物车')
                .fontSize(12)
                .fontColor(this.currentTab === 1 ? '#0891b2' : '#666666')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Center)
            .padding({ top: 10, bottom: 10 })
            .onClick(() => {
              this.currentTab = 1
              router.pushUrl({
                url:'view/cart',
              })
            })

            // 我的
            Column() {
              Image($r(this.currentTab === 2 ? 'app.media.grzx_on':'app.media.grzx'))
                .width(24)
                .height(24)
                .margin({ bottom: 4 })
              Text('我的')
                .fontSize(12)
                .fontColor(this.currentTab === 2 ? '#0891b2' : '#666666')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Center)
            .padding({ top: 10, bottom: 10 })
            .onClick(() => {
              this.currentTab = 2
              router.pushUrl({
                url:'infopages/MyInfoPage',
                params: new UserClass(this.userName, this.passWord)
              })
            })
          }
          .width('100%')
          .backgroundColor(Color.White)
          .shadow({ radius: 8, color: '#20000000', offsetX: 0, offsetY: -2 })
          .border({ width: { top: 1 }, color: '#eeeeee' })
        }
        .width('100%')
        .position({ x: 0, y: '96%' }) // 定位到底部
        .margin({ top: -70 }) // 向上偏移导航栏高度
      }
      .height('100%')
      .width('100%')
      .backgroundColor('#F1F3F5')
    }.hideTitleBar(true)
.navDestination(this.pageMap)
    .mode(NavigationMode.Stack)
  }
}