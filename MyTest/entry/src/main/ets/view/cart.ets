import { router } from '@kit.ArkUI'
import { UserClass } from '../model/UserClass';

@Entry
@Component
struct ProductListPage {
  @State userName: string = '';
  @State passWord:string=''
  @State currentTab: number = 1
  // 商品选中状态
  @State firstProductSelected: boolean = false
  @State secondProductSelected: boolean = false
  @State thirdProductSelected: boolean = false
  @State qbTmp: boolean = false
  // 总价
  @State totalPrice: number = 0

  build() {
    Column() {
      // Scroll(){
          Column() {
            // 第一个商品 - 特殊样式
            this.FirstProductItem()
            // 分隔线
            Divider()
              .strokeWidth(1)
              .color('#E0E0E0')
              .margin({ top: 16, bottom: 16 })

            // 第二个商品
            Column() {
              Row() {
                // 第一个勾选框
                Column() {
                  if (this.secondProductSelected) {
                    Image($r('app.media.gx_on'))
                      .width(20)
                      .height(20)
                  } else {
                    Image($r('app.media.gx'))
                      .width(20)
                      .height(20)
                  }
                }
                .width(30)
                .height(30)
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
                .onClick(() => {
                  this.toggleSecondProduct()
                })

                // 店铺名称 - 特殊样式
                Text('淘宝 黑色商务衣品汇 >')
                  .fontSize(16)
                  .fontColor('#000000')
                  .fontWeight(FontWeight.Medium)
                  .layoutWeight(1)
                  .textAlign(TextAlign.Start)
                  .margin({ left: 8 })
              }
              .width('100%')
              .margin({ bottom: 12 })

              Row() {
                Column() {
                  if (this.secondProductSelected) {
                    Image($r('app.media.gx_on'))
                      .width(20)
                      .height(20)
                  } else {
                    Image($r('app.media.gx'))
                      .width(20)
                      .height(20)
                  }
                }
                .width(30)
                .height(30)
                .justifyContent(FlexAlign.Start)
                .alignItems(HorizontalAlign.Start)
                .onClick(() => {
                  this.toggleSecondProduct()
                })
                // 商品图片
                Column() {
                  // 第二个勾选框 - 在图片上
                  Stack({ alignContent: Alignment.TopStart }) {
                    Column() {
                      Image($r('app.media.model2'))
                        .height(80)
                        .borderRadius(15)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.Start)
                    .alignItems(HorizontalAlign.Start)
                    .backgroundColor('#E8F4FD')
                  }
                }
                .width(80)
                .height(80)
                .margin({ right: 12 })

                // 商品信息
                Column({ space: 6 }) {
                  // 商品标题
                  Row(){
                    Text('炫酷黑衬衫')
                      .fontSize(14)
                      .fontColor('#000000')
                      .fontWeight(FontWeight.Medium)
                      .textAlign(TextAlign.Start)
                      .width(130)
                    Button(){
                      Text("-")
                        .fontSize(14)
                        .fontColor(Color.White)
                    }
                    .width(35)
                    .height(20)
                    Text('1')
                      .fontSize(16)
                    Button(){
                      Text("+")
                        .fontSize(14)
                        .fontColor(Color.White)
                    }
                    .width(35)
                    .height(20)
                  }.width('100%')

                  // 尺码
                  Text('尺码：XL')
                    .fontSize(14)
                    .fontColor('#666666')
                    .width('100%')
                    .textAlign(TextAlign.Start)

                  // 描述
                  Text('采用弹性面料,时尚修身。')
                    .fontSize(14)
                    .fontColor('#666666')
                    .width('100%')
                    .textAlign(TextAlign.Start)

                  // 价格信息
                  Row() {
                    Text('￥12')
                      .fontSize(16)
                      .fontColor('#FF4400')
                      .fontWeight(FontWeight.Medium)

                    Text('券后价格￥10')
                      .fontSize(14)
                      .fontColor('#FF4400')
                      .margin({ left: 8 })
                  }
                  .width('100%')
                  .margin({ top: 6 })

                  // 销售信息
                  Text('24小时217+抢购')
                    .fontSize(12)
                    .fontColor('#999999')
                    .width('100%')
                    .textAlign(TextAlign.Start)
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)
              }
              .width('100%')
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .shadow({ radius: 6, color: '#1A000000', offsetX: 0, offsetY: 2 })

            // 分隔线
            Divider()
              .strokeWidth(1)
              .color('#E0E0E0')
              .margin({ top: 16, bottom: 16 })

            // 第3个商品
            Column() {
              Row() {
                // 第一个勾选框
                Column() {
                  if (this.thirdProductSelected) {
                    Image($r('app.media.gx_on'))
                      .width(20)
                      .height(20)
                  } else {
                    Image($r('app.media.gx'))
                      .width(20)
                      .height(20)
                  }
                }
                .width(30)
                .height(30)
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
                .onClick(() => {
                  this.toggleThirdProduct()
                })

                // 店铺名称 - 特殊样式
                Text('天猫 粉色最可爱女孩服装店 >')
                  .fontSize(16)
                  .fontColor('#000000')
                  .fontWeight(FontWeight.Medium)
                  .layoutWeight(1)
                  .textAlign(TextAlign.Start)
                  .margin({ left: 8 })
              }
              .width('100%')
              .margin({ bottom: 12 })

              Row() {
                Column() {
                  if (this.thirdProductSelected) {
                    Image($r('app.media.gx_on'))
                      .width(20)
                      .height(20)
                  } else {
                    Image($r('app.media.gx'))
                      .width(20)
                      .height(20)
                  }
                }
                .width(30)
                .height(30)
                .justifyContent(FlexAlign.Start)
                .alignItems(HorizontalAlign.Start)
                .onClick(() => {
                  this.toggleThirdProduct()
                })
                // 商品图片
                Column() {
                  // 第二个勾选框 - 在图片上
                  Stack({ alignContent: Alignment.TopStart }) {
                    Column() {
                      Image($r('app.media.model3'))
                        .height(80)
                        .borderRadius(15)
                    }
                    .width('100%')
                    .height('100%')
                    .justifyContent(FlexAlign.Start)
                    .alignItems(HorizontalAlign.Start)
                    .backgroundColor('#E8F4FD')
                  }
                }
                .width(80)
                .height(80)
                .margin({ right: 12 })

                // 商品信息
                Column({ space: 6 }) {
                  // 商品标题
                  Row(){
                    Text('粉色可爱衬衫')
                      .fontSize(14)
                      .fontColor('#000000')
                      .fontWeight(FontWeight.Medium)
                      .textAlign(TextAlign.Start)
                      .width(130)
                    Button(){
                      Text("-")
                        .fontSize(14)
                        .fontColor(Color.White)
                    }
                    .width(35)
                    .height(20)
                    Text('1')
                      .fontSize(16)
                    Button(){
                      Text("+")
                        .fontSize(14)
                        .fontColor(Color.White)
                    }
                    .width(35)
                    .height(20)
                  }.width('100%')

                  // 尺码
                  Text('尺码：XS')
                    .fontSize(14)
                    .fontColor('#666666')
                    .width('100%')
                    .textAlign(TextAlign.Start)

                  // 描述
                  Text('采用轻薄透气面料,适合各种场合。')
                    .fontSize(14)
                    .fontColor('#666666')
                    .width('100%')
                    .textAlign(TextAlign.Start)

                  // 价格信息
                  Row() {
                    Text('￥22')
                      .fontSize(16)
                      .fontColor('#FF4400')
                      .fontWeight(FontWeight.Medium)

                    Text('券后价格￥19')
                      .fontSize(14)
                      .fontColor('#FF4400')
                      .margin({ left: 8 })
                  }
                  .width('100%')
                  .margin({ top: 6 })

                  // 销售信息
                  Text('24小时98+抢购')
                    .fontSize(12)
                    .fontColor('#999999')
                    .width('100%')
                    .textAlign(TextAlign.Start)
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)
              }
              .width('100%')
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .shadow({ radius: 6, color: '#1A000000', offsetX: 0, offsetY: 2 })
          }
          .width('100%')
          .padding(16)

        // 底部结算栏
        this.BottomBar()
      // }.scrollable(ScrollDirection.Vertical) // 设置垂直方向滚动
      // .scrollBar(BarState.On) // 显示滚动条
      // .scrollBarColor('#999999') // 滚动条颜色
      // .scrollBarWidth(4) // 滚动条宽度
      // .edgeEffect(EdgeEffect.Spring) // 滚动边缘效果
      // .height('120%')

// 底部导航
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
    .backgroundColor('#F5F5F5')
  }

  // 第一个商品 - 特殊样式
  @Builder
  FirstProductItem() {
    Column() {
      Row() {
        // 第一个勾选框
        Column() {
          if (this.firstProductSelected) {
            Image($r('app.media.gx_on'))
              .width(20)
              .height(20)
          } else {
            Image($r('app.media.gx'))
              .width(20)
              .height(20)
          }
        }
        .width(30)
        .height(30)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.toggleFirstProduct()
        })

        // 店铺名称 - 特殊样式
        Text('淘宝 White服装店 >')
          .fontSize(16)
          .fontColor('#000000')
          .fontWeight(FontWeight.Medium)
          .layoutWeight(1)
          .textAlign(TextAlign.Start)
          .margin({ left: 8 })
      }
      .width('100%')
      .margin({ bottom: 12 })

      Row() {
        Column() {
          if (this.firstProductSelected) {
            Image($r('app.media.gx_on'))
              .width(20)
              .height(20)
          } else {
            Image($r('app.media.gx'))
              .width(20)
              .height(20)
          }
        }
        .width(30)
        .height(30)
        .justifyContent(FlexAlign.Start)
        .alignItems(HorizontalAlign.Start)
        .onClick(() => {
          this.toggleFirstProduct()
        })
        // 商品图片
        Column() {
          // 第二个勾选框 - 在图片上
          Stack({ alignContent: Alignment.TopStart }) {
            Column() {
              Image($r('app.media.model1'))
                .height(90)
                .borderRadius(15)
            }
            .width('100%')
            .height('100%')
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
            .backgroundColor('#E8F4FD')
          }
        }
        .width(80)
        .height(80)
        .margin({ right: 12 })

        // 商品信息
        Column({ space: 4 }) {
          // 商品标题
          Row(){
            Text('经典白衬衫2024新款百搭')
              .fontSize(12)
              .fontColor('#000000')
              .fontWeight(FontWeight.Medium)
              .textAlign(TextAlign.Start)
              .width(130)
            Button(){
              Text("-")
                .fontSize(14)
                .fontColor(Color.White)
            }
              .width(35)
              .height(20)
            Text('1')
              .fontSize(16)
            Button(){
              Text("+")
                .fontSize(14)
                .fontColor(Color.White)
            }
            .width(35)
            .height(20)
          }.width('100%')

          // 尺码
          Text('尺码：L')
            .fontSize(12)
            .fontColor('#666666')
            .width('100%')
            .textAlign(TextAlign.Start)

          // 描述
          Text('采用100%抗撕面料，舒适耐用。')
            .fontSize(8)
            .fontColor('#666666')
            .width('100%')
            .textAlign(TextAlign.Start)

          // 价格信息
          Row() {
            Text('￥98')
              .fontSize(12)
              .fontColor('#FF4400')
              .fontWeight(FontWeight.Medium)

            Text('券后价格￥90')
              .fontSize(10)
              .fontColor('#FF4400')
              .margin({ left: 8 })
          }
          .width('100%')
          .margin({ top: 6 })

          // 销售信息
          Text('24小时142+抢购')
            .fontSize(10)
            .fontColor('#999999')
            .width('100%')
            .textAlign(TextAlign.Start)
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .shadow({ radius: 6, color: '#1A000000', offsetX: 0, offsetY: 2 })
  }

  // 底部结算栏
  @Builder
  BottomBar() {
    Row() {
      // 全选
      Row() {
        Column() {
          if (this.qbTmp) {
            Image($r('app.media.gx_on'))
              .width(20)
              .height(20)
          } else {
            Image($r('app.media.gx'))
              .width(20)
              .height(20)
          }
        }
        .width(30)
        .height(30)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.qb()
        })

        Text('全选')
          .fontSize(16)
          .fontColor('#000000')
          .margin({ left: 8 })
      }
      .layoutWeight(1)
      .alignItems(VerticalAlign.Center)

      Text('罗贵斌')
        .fontSize(14)
        .fontColor('#666666')
        .margin({ right: 20 })

      // 合计价格
      Column() {
        Text('合计：￥' + this.totalPrice.toString())
          .fontSize(16)
          .fontColor('#FF0000')
          .fontWeight(FontWeight.Medium)
      }

      // 结算按钮
      Column() {
        Text('结算')
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Medium)
      }
      .width(80)
      .height(40)
      .backgroundColor('#FF0000')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .borderRadius(4)
      .margin({ left: 16 })
    }
    .width('100%')
    .height(60)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .alignItems(VerticalAlign.Center)
    .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: -2 })
  }

  // 切换第一个商品选中状态
  toggleFirstProduct(): void {
    this.firstProductSelected = !this.firstProductSelected
    this.calculateTotalPrice()
  }
  toggleSecondProduct(): void {
    this.secondProductSelected = !this.secondProductSelected
    this.calculateTotalPrice()
  }
  toggleThirdProduct(): void {
    this.thirdProductSelected = !this.thirdProductSelected
    this.calculateTotalPrice()
  }
  qb(): void {
    if(this.qbTmp){
      this.firstProductSelected = false
      this.secondProductSelected = false
      this.thirdProductSelected = false
      this.qbTmp = false
      this.calculateTotalPrice()
    }else {
      this.firstProductSelected = true
      this.secondProductSelected = true
      this.thirdProductSelected = true
      this.qbTmp = true
      this.calculateTotalPrice()
    }

  }
  // 切换其他商品选中状态

  // 计算总价
  calculateTotalPrice(): void {
    let total: number = 0

    if (this.firstProductSelected) {
      total += 90 // 第一个商品的券后价格
    }

    if (this.secondProductSelected) {
      total += 10 // 第二个商品的券后价格
    }

    if (this.thirdProductSelected) {
      total += 19 // 第三个商品的券后价格
    }

    this.totalPrice = total
  }
}