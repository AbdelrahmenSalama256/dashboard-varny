
class SocialMediaModel{
  int ? id;
  String ? platform;
  String ? link;
  SocialMediaModel(
      {
    this.link,
    this.id,
    this.platform,
  });

  factory SocialMediaModel.jsonData(data){
    return SocialMediaModel(
      platform: data['platform'],
      id: data['id'],
      link: data['link'],
    );
  }



}

