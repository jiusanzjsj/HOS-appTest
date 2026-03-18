export class ArticleClass{
  id: string = '';
  imageSrc: string = '';
  title: string = '';

  constructor(id: string, imageSrc: string, title: string) {
    this.id = id;
    this.imageSrc = imageSrc;
    this.title = title;
  }

}