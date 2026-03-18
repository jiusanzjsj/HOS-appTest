import { router } from "@kit.ArkUI";
import { UserClass } from "../model/UserClass";


export interface Category {
  name: string;
  icon: string;
}

export interface TabItem {
  name: string;
  index: number;
}
@Entry
@Component
@Preview
struct login {
  @State userName: string = '';
  @State passWord:string=''
  @State currentTab: number = 0
  @State currentBottomNav: number = 0

  private categories: Category[] = [
    { name: '手机', icon: '📱' },
    { name: '平板', icon: '📟' },
    { name: '智慧屏', icon: '📺' },
    { name: '穿戴', icon: '⌚' }
  ]


  build() {

    Column(){
      Scroll(){
        Column() {
          // 导航栏
          Row() {
            Text('华为')
              .fontSize(24)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
            Blank()
            Text('AITO汽车')
              .fontSize(14)
              .fontColor(Color.Black)
              .fontWeight(Color.Black)
            Blank()
            Text('罗贵斌')
              .fontSize(14)
              .fontColor(Color.Black)
          }
          .width('100%')
          .padding({ left: 16, right: 120, top: 10, bottom: 10 })
          .backgroundColor(Color.White)

          // 搜索区域
          Row() {
            Row() {
              // 搜索图标 - 使用文本图标作为占位符
              Text('🔍')
                .fontSize(16)
                .margin({ right: 8 })
              TextInput({ placeholder: '搜索...' })
                .fontSize(14)
                .layoutWeight(1)
                .backgroundColor(Color.Transparent)
                .border({ width: 0 })

            }
            .width('70%')
            .padding({ left: 16, right: 16})
            .backgroundColor('#f5f5f5')
            .borderRadius(20)
            Image($r('app.media.ic_public_scan'))
              .width(20)
              .margin({left:30,right:30})
            Image($r('app.media.ic_public_comments'))
              .width(20)
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 12, bottom: 12 })
          .backgroundColor(Color.White)
          // 标签导航
          Scroll() {
            Row() {
              Column(){
                Image($r('app.media.categories_1'))
                  .width(80)
                Text('智慧办公')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_2'))
                  .width(80)
                Text('智慧家居')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_3'))
                  .width(80)
                Text('华为手机')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_4'))
                  .width(80)
                Text('影音娱乐')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_5'))
                  .width(80)
                Text('健康运动')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_6'))
                  .width(80)
                Text('AITO汽车')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_7'))
                  .width(80)
                Text('华为智选')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_8'))
                  .width(80)
                Text('鸿蒙智联')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_9'))
                  .width(80)
                Text('企业商用')
                  .fontSize(14)
              }
              Column(){
                Image($r('app.media.categories_10'))
                  .width(80)
                Text('全屋智能')
                  .fontSize(14)
              }
            }
            .padding({ top: 10, bottom: 10 })
          }
          .scrollable(ScrollDirection.Horizontal)
          .border({ width: { bottom: 1 }, color: '#eeeeee' })

          Row(){
            Image($r('app.media.recommended_product_1'))
              .width(90)
              .padding({left:5,right:5})
            Image($r('app.media.recommended_product_2'))
              .width(90)
              .padding({left:5,right:5})
            Image($r('app.media.recommended_product_3'))
              .width(90)
              .padding({left:5,right:5})
            Image($r('app.media.recommended_product_4'))
              .width(90)
              .padding({left:5,right:5})
          } .width('100%')
          // .aspectRatio(1) // 保持1:1宽高比
          .borderRadius(8)
          .height(130)
          .padding({left:15})


          // 分类导航
          Row() {
            ForEach(this.categories, (item: Category, index: number) => {
              // CategoryItem({ category: item })
            })
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceAround)
          .padding({ top: 15, bottom: 15 })
          .backgroundColor(Color.White)
          .border({ width: { bottom: 1 }, color: '#eeeeee' })


          //珍品推荐
          Column() {
            // 页面标题
            Row(){
              Text('甄选推荐')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor('#000000')
                .padding({ top: 20, bottom: 20,left:20,right:200 })
              Text('更多 >')
                .fontSize(14)
                .fontColor('#999999')
            }.width('100%')
            // 商品网格 - 一排两个
            Grid() {
              // 商品卡片1
              GridItem() {
                Column() {
                  // 图片区域
                  Column() {
                    Image($r('app.media.section_product_1'))
                  }
                  .width('100%')
                  .height(120)
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                  .backgroundColor('#F0F0F0')

                  // 信息区域
                  Column({ space: 6 }) {
                    Text('MateBook X Pro 12代')
                      .fontSize(12)
                      .fontColor('#000000')
                      .fontWeight(FontWeight.Medium)
                      .width('100%')
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text('V1-V5优惠400元/12期免息')
                      .fontSize(8)
                      .fontColor('#d10f32')
                      .padding({left:5,right:5,top:1,bottom:1})
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .border({ width: 1, color: '#d10f32' })
                      .borderRadius(2)
                      .margin({top:19})

                    Text('￥10999')
                      .fontSize(12)
                      .fontColor('#d10f32')
                      .fontWeight(FontWeight.Bold)

                    Text('2571人评论 95%好评')
                      .fontSize(10)
                      .fontColor('#999999')
                  }
                  .padding(8)
                  .width('100%')
                  .backgroundColor('#FFFFFF')
                }
                .width('100%')
                .borderRadius(8)
                .backgroundColor('#FFFFFF')
              }

              // 商品卡片2
              GridItem() {
                Column() {
                  // 图片区域
                  Column() {
                    Image($r('app.media.section_product_2'))
                  }
                  .width('100%')
                  .height(120)
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                  .backgroundColor('#F0F8FF')

                  // 信息区域
                  Column({ space: 6 }) {
                    Row(){
                      Text('新品')
                        .fontSize(8)
                        .fontColor(Color.White)
                        .padding({left:2,right:2,top:1,bottom:1})
                        .margin({right:1})
                        .borderRadius(2)
                        .backgroundColor('#fc5a54')
                      Text('HUAWEI Mate 50')
                        .fontSize(12)
                        .fontColor('#000000')
                        .fontWeight(FontWeight.Medium)
                        .width('100%')
                        .textAlign(TextAlign.Start)
                        .maxLines(2)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                    }

                    Text('北斗卫星消息|低电量应急...')
                      .fontSize(11)
                      .fontColor('#666666')
                      .width('100%')
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text('第一代直播模拟机')
                      .fontSize(8)
                      .fontColor('#d10f32')
                      .padding({left:5,right:5,top:1,bottom:1})
                      .textAlign(TextAlign.Start)
                      .border({ width: 1, color: '#d10f32' })
                      .borderRadius(2)

                    Text('￥4999')
                      .fontSize(12)
                      .fontColor('#d10f32')
                      .fontWeight(FontWeight.Bold)

                    Text('2571人评论 95%好评')
                      .fontSize(10)
                      .fontColor('#999999')
                  }
                  .padding(8)
                  .width('100%')
                  .backgroundColor('#FFFFFF')
                }
                .width('100%')
                .borderRadius(8)
                .backgroundColor('#FFFFFF')
              }

              GridItem() {
                Column() {
                  // 图片区域
                  Column() {
                    Image($r('app.media.section_product_3'))
                  }
                  .width('100%')
                  .height(120)
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                  .backgroundColor('#F0F0F0')

                  // 信息区域
                  Column({ space: 6 }) {
                    Text('Sound X NEW')
                      .fontSize(12)
                      .fontColor('#000000')
                      .fontWeight(FontWeight.Medium)
                      .width('100%')
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text('最高省100')
                      .fontSize(8)
                      .fontColor('#d10f32')
                      .padding({left:5,right:5,top:1,bottom:1})
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .border({ width: 1, color: '#d10f32' })
                      .borderRadius(2)
                      .margin({top:19})

                    Text('￥2499')
                      .fontSize(12)
                      .fontColor('#d10f32')
                      .fontWeight(FontWeight.Bold)

                    Text('2571人评论 95%好评')
                      .fontSize(10)
                      .fontColor('#999999')
                  }
                  .padding(8)
                  .width('100%')
                  .backgroundColor('#FFFFFF')
                }
                .width('100%')
                .borderRadius(8)
                .backgroundColor('#FFFFFF')
              }

              // 商品卡片2
              GridItem() {
                Column() {
                  // 图片区域
                  Column() {
                    Image($r('app.media.section_product_4'))
                  }
                  .width('100%')
                  .height(120)
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                  .backgroundColor('#F0F8FF')

                  // 信息区域
                  Column({ space: 6 }) {
                    Text('HUAWEI MatePad Air')
                      .fontSize(12)
                      .fontColor('#000000')
                      .fontWeight(FontWeight.Medium)
                      .width('100%')
                      .textAlign(TextAlign.Start)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text('144Hz高割全面屏')
                      .fontSize(11)
                      .fontColor('#666666')
                      .width('100%')
                      .textAlign(TextAlign.Center)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text('限时直降300')
                      .fontSize(8)
                      .fontColor('#d10f32')
                      .padding({left:5,right:5,top:1,bottom:1})
                      .textAlign(TextAlign.Start)
                      .border({ width: 1, color: '#d10f32' })
                      .borderRadius(2)

                    Text('￥2599')
                      .fontSize(12)
                      .fontColor('#d10f32')
                      .fontWeight(FontWeight.Bold)

                    Text('2571人评论 95%好评')
                      .fontSize(10)
                      .fontColor('#999999')
                  }
                  .padding(8)
                  .width('100%')
                  .backgroundColor('#FFFFFF')
                }
                .width('100%')
                .borderRadius(8)
                .backgroundColor('#FFFFFF')
              }
            }
            .columnsTemplate('1fr 1fr')
            .columnsGap(12)
            .rowsGap(12)
            .width('90%')
            .margin({ bottom: 12 })
          }
          .width('90%')
          .margin(20)
          .backgroundColor(Color.White)
          .alignItems(HorizontalAlign.Center)
          .justifyContent(FlexAlign.Start)
          .borderRadius(20)





        }
        .width('100%')
        .height('100%')
        .backgroundColor('#f5f5f5')
      }.scrollable(ScrollDirection.Vertical) // 设置垂直方向滚动
      .scrollBar(BarState.On) // 显示滚动条
      .scrollBarColor('#999999') // 滚动条颜色
      .scrollBarWidth(4) // 滚动条宽度
      .edgeEffect(EdgeEffect.Spring) // 滚动边缘效果
      .height('135%')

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
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F8F8')
    }

}
class Product {
  id: number = 0
  title: string = ''
  features: string = ''
  promotion: string = ''
  promotionTag: string = ''
  price: number = 0
  commentCount: number = 0
  rating: number = 0
  imageColor: string = '#F5F5F5'
}