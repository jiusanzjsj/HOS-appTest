@Preview
@Component

export struct ToDoList{
  private totalTask:Array<string>=['早期晨练','准备早起','阅读名著','学习鸿蒙','看剧放松','罗贵斌']
  build() {
    NavDestination(){
      Column({space:20}){
        Text('待办')
          .fontSize(30)
          .fontWeight(600)
          .fontColor(Color.Blue)
          .width('100%')
          .margin(20)

        ForEach(this.totalTask,(item:string)=>{
          ToDoItem({content:item})
        },(item:string)=>item)
      }.width('100%')
      .height('100%')
      .backgroundColor('#F1F3F5')
      .padding(20)
    }

  }
}

// @Preview
@Component

struct ToDoItem{
  @Prop content:string
  @State iscComplete:boolean = false;

  @Builder
  lableIcon(icon:Resource){
    Image(icon)
      .width(30)
      .height(30)
      .margin(20)
      .objectFit(ImageFit.Contain)
  }
  build() {
    Row(){
      if(this.iscComplete){
        this.lableIcon($r('app.media.ic_ok'))
      }else{
        this.lableIcon($r('app.media.ic_default'))
      }

      Text(this.content)
        .fontSize(20)
        .fontWeight(600)
        .fontColor(this.iscComplete?'#999999':Color.Brown)
        .decoration({type:this.iscComplete?TextDecorationType.LineThrough:TextDecorationType.None})
    }.width('90%')
    .height(50)
    .borderRadius(15)
    .backgroundColor(Color.White)
    .onClick(()=>{
      this.iscComplete = !this.iscComplete
    })
  }
}