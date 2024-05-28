
class VendorModel{
int ? id;
String ? name;
String ? contactPerson;
String ? phoneNumber;
String ? createdAt;
String ? updatedAt;

 VendorModel(
     {this.name,
      this.id,
      this.createdAt,
      this.updatedAt,
      this.phoneNumber,
      this.contactPerson});

 factory VendorModel.jsonData(data){
   return  VendorModel(
     id: data['id'],
     name: data['name'],
     updatedAt: data['updated_at'],
     createdAt: data['created_at'],
     contactPerson: data['contact_person'],
     phoneNumber: data['phone_number'],
   );
 }


}
