
class PolicyModel{
  int ? id;
  String ? title;
  String ? titleAr;
  String ? content;
  String ? contentAr;
  String ? createdAt;
  String ? updatedAt;

  PolicyModel(
      {this.title, this.id, this.updatedAt, this.createdAt, this.content,this.contentAr,this.titleAr});

  factory PolicyModel.jsonData(data){
    return PolicyModel(
      updatedAt: data['updated_at'],
      createdAt: data['created_at'],
      id: data['id'],
      title: data['title'],
      content: data['content'],
      titleAr: data['title_ar'],
      contentAr: data['content_ar'],
    );
  }

}