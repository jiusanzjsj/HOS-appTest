import { ArticleClass } from '../model/ArticleClass'

@Preview
@Component
export struct MyListView{
  @Consume('userInfoStack')userInfoStack:NavPathStack
  @State mineList: Array<ArticleClass> = [
    new ArticleClass('1','app.media.ic_privacy','用户数据'),
    new ArticleClass('2','app.media.ic_data','待办事项'),
    new ArticleClass('3','app.media.ic_menu','通用设置'),
    new ArticleClass('4','app.media.ic_about','其他')
  ];

  navRoute(index:number):string {
    if (index == 2) {
      return 'ToDoList'
    } else {
      return ''
    }
  }

build() {
    Column(){
      List(){
        ForEach(this.mineList, (item:ArticleClass, index:number)=>{
          ListItem(){
            UserItem({userItem:item})
              .onClick(()=>{
                const index = Number(item.id)
                this.userInfoStack.replacePath({name:this.navRoute(index)})
              })
          }
        }, (item:ArticleClass, index:number)=>item.id)
      }.scrollBar(BarState.Off)
      .divider({
        strokeWidth:1,
        startMargin:5,
        endMargin:5,
        color:Color.Grey
      })

    }.width('90%')
    .height('45%')
    .backgroundColor(Color.White)
    .borderRadius(15)
    .padding(20)
  }
}

// @Preview
@Component
struct UserItem{
  @Prop userItem:ArticleClass;

  build() {
    Row(){
      Image($r(this.userItem.imageSrc))
        .width(35)
        .height(35)

      Text(this.userItem.title)
        .fontSize(20)
        .margin({left:15})

      Blank()

      Image($r('app.media.ic_arrow'))
        .width(20)
        .height(20)

    }.width('100%')
    .height(70)
    .padding({left:15,right:15})
    .justifyContent(FlexAlign.SpaceBetween)
  }
}