import 'package:jas_diamond_app/app.dart';

class UserCompanyInfoModel {
  String? message;
  String? userJBTNumber;
  String? userTaxId;
  String? yearsInBusiness;
  String? comment;
  String? refCompanyName1;
  String? refContactName1;
  String? refEmail1;
  String? refPhone1;
  String? refCompanyName2;
  String? refContactName2;
  String? refEmail2;
  String? refPhone2;
  String? refCompanyName3;
  String? refContactName3;
  String? refEmail3;
  String? refPhone3;
  String? markup;

  UserCompanyInfoModel(
      {this.message,
      this.userJBTNumber,
      this.userTaxId,
      this.yearsInBusiness,
      this.comment,
      this.refCompanyName1,
      this.refContactName1,
      this.refEmail1,
      this.refPhone1,
      this.refCompanyName2,
      this.refContactName2,
      this.refEmail2,
      this.refPhone2,
      this.refCompanyName3,
      this.refContactName3,
      this.refEmail3,
      this.refPhone3,
      this.markup});

  UserCompanyInfoModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    userJBTNumber = json['userJBTNumber'];
    userTaxId = json['userTaxId'];
    yearsInBusiness = json['yearsInBusiness'];
    comment = json['comment'];
    refCompanyName1 = json['refCompanyName1'];
    refContactName1 = json['refContactName1'];
    refEmail1 = json['refEmail1'];
    refPhone1 = json['refPhone1'];
    refCompanyName2 = json['refCompanyName2'];
    refContactName2 = json['refContactName2'];
    refEmail2 = json['refEmail2'];
    refPhone2 = json['refPhone2'];
    refCompanyName3 = json['refCompanyName3'];
    refContactName3 = json['refContactName3'];
    refEmail3 = json['refEmail3'];
    refPhone3 = json['refPhone3'];
    markup = json['markup'];
  }

  Map<String, String> toJson() {
    final Map<String, String> data = <String, String>{};
    data['userId'] = dataStorage.read('ID');
    data['message'] = message.toString();
    data['userJBTNumber'] = userJBTNumber.toString();
    data['userTaxId'] = userTaxId.toString();
    data['yearsInBusiness'] = yearsInBusiness.toString();
    data['comment'] = comment.toString();
    data['refCompanyName1'] = refCompanyName1.toString();
    data['refContactName1'] = refContactName1.toString();
    data['refEmail1'] = refEmail1.toString();
    data['refPhone1'] = refPhone1.toString();
    data['refCompanyName2'] = refCompanyName2.toString();
    data['refContactName2'] = refContactName2.toString();
    data['refEmail2'] = refEmail2.toString();
    data['refPhone2'] = refPhone2.toString();
    data['refCompanyName3'] = refCompanyName3.toString();
    data['refContactName3'] = refContactName3.toString();
    data['refEmail3'] = refEmail3.toString();
    data['refPhone3'] = refPhone3.toString();
    data['markup'] = markup.toString();
    return data;
  }
}
