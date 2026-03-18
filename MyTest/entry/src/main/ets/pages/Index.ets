import { Prompt, router } from '@kit.ArkUI';
import { UserClass } from '../model/UserClass';

@Entry
@Component
struct Index {
  @State userName: string = '';
  @State passWord:string=''

  build() {
    Column(){
      Image($r('app.media.icon'))
        .width(78)
        .height(78)
        .margin(8)

      Text('登录页面')
        .fontSize(24)
        .fontWeight(600)

      Text('登录账号以使用更多服务')
        .fontSize(16)
        .fontColor(Color.Gray)
        .margin({top:10, bottom:15})

      Column(){
        TextInput({placeholder:'账号'})
          .maxLength(11)
          .inputStyle()
          .onChange((value:string)=>{
            this.userName=value
          })

        Line()
          .width('95%')
          .height(0.5)
          .backgroundColor(Color.Grey)
          .margin({left:12,right:12})

        TextInput({placeholder:'密码'})
          .maxLength(8)
          .inputStyle()
          .type(InputType.Password)
          .onChange((value:string)=>{
            this.passWord=value
          })

      }.width('90%')
      .borderRadius(15)
      .backgroundColor(Color.White)
      .margin(20)

      Row(){
        Text('短信验证码登录')
          .blueTextStyle()

        Text('忘记密码')
          .blueTextStyle()

      }.width('80%')
      .justifyContent(FlexAlign.SpaceBetween)

      Button('登录')
        .width('70%')
        .height(40)
        .fontSize(20)
        .margin(30)
        .onClick( ()=>{
          console.log('用户名为：'+this.userName)
          console.log('密码为：'+this.passWord)

          if(this.passWord == '123456'){
            router.pushUrl({
              url:'view/login',
              params: new UserClass(this.userName, this.passWord)
            })
          }else {
            Prompt.showDialog({
              message:'密码错误'
            })
          }
        })

      Text('注册账号')
        .blueTextStyle()

      Text('罗贵斌')
        .fontColor(Color.Brown)
        .fontWeight(600)
        .fontSize(20)
        .margin(30)
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#F1F3F5')
  }
}

@Extend(TextInput) function inputStyle() {
  .placeholderColor('#99182431')
  .style(TextInputStyle.Inline)
  .height(48)
  .fontSize(16)
  .backgroundColor(Color.White)
  .margin({ top: 4})
  .padding({ left: 12})
}

@Extend(Text) function blueTextStyle() {
  .fontColor('#007DFF')
  .fontSize(14)
  .fontWeight(FontWeight.Medium)
}