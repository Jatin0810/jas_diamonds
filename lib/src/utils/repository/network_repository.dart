import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:jas_diamond_app/export.dart';

class NetworkRepository {
  static final NetworkRepository _networkRepository =
      NetworkRepository._internal();

  factory NetworkRepository() {
    return _networkRepository;
  }
  NetworkRepository._internal();
  static Circle processIndicator = Circle();

  login(data, context) async {
    processIndicator.show(context);
    var uri = Uri.parse(AppConstants.apiEndPoint + AppConstants.login);

    var request = http.MultipartRequest("POST", uri);
    request.headers.addAll({
      // 'Apikey':
          // add your api key if needed for login,
    });

    request.fields.addAll(data);
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  forgetPassword(data, context) async {
    processIndicator.show(context);
    var uri = Uri.parse(AppConstants.apiEndPoint + AppConstants.forgetPassword);
    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  getUserAccountDetails(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.userAccountDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  saveUserAcoountDetails(data,context) async {
    var uri = Uri.parse(
        AppConstants.apiEndPoint + AppConstants.saveUserAcoountDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  Future<dynamic> uploadProfileImage(
    File? uploadImage,
    String apiEndPoint,
    String imageName,
  ) async {
    // processIndicator.show(context);
    var uri = Uri.parse(apiEndPoint);
    var request = http.MultipartRequest("POST", uri);

    if (uploadImage != null) {
      var stream = http.ByteStream(Stream.castFrom(uploadImage.openRead()));
      var length = await uploadImage.length();
      var drivingImageFile = http.MultipartFile(
        imageName,
        stream,
        length,
        filename: uploadImage.path.split('/').last,
      );
      request.files.add(drivingImageFile);
    }

    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    // processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  updateProfileImage(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.getUserAddresses);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  getUserAddresses(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.getUserAddresses);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  addUserAddresses(data, context) async {
    processIndicator.show(context);
    var uri = Uri.parse(
        AppConstants.apiEndPoint + AppConstants.saveUserAddressDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  getUserInquiries() async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.getUserInquiries);

    var request = http.MultipartRequest("POST", uri);
    // request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  getDiamondDetails(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.getDiamondDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  changePasswod(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.changeUserPassword);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  getFilterProductList(data, context) async {
    if (context != null) {
      processIndicator.show(context);
    }
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.filterProductList);
    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    if (context != null) {
      processIndicator.hide(context);
    }
    return response.stream.transform(utf8.decoder);
  }

  userWishlist() async {
    var uri = Uri.parse(AppConstants.apiEndPoint + AppConstants.userWishlist);

    var request = http.MultipartRequest("POST", uri);

    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  addWhishlist(data, context) async {
    processIndicator.show(context);
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.addProductToWishlist);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  setInquiry(data, context) async {
    processIndicator.show(context);
    var uri = Uri.parse(AppConstants.apiEndPoint + AppConstants.setInquiry);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  emailProductDetails(data, context) async {
    // processIndicator.show(context);
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.emailProductDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    // processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  getUserCompanyInfo(data) async {
    var uri =
        Uri.parse(AppConstants.apiEndPoint + AppConstants.getUserCompanyInfo);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  saveUserCompanyDetails(data) async {
    var uri = Uri.parse(
        AppConstants.apiEndPoint + AppConstants.saveUserCompanyDetails);

    var request = http.MultipartRequest("POST", uri);
    request.fields.addAll(data);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    return response.stream.transform(utf8.decoder);
  }

  logout(context) async {
    processIndicator.show(context);
    var uri = Uri.parse(AppConstants.apiEndPoint + AppConstants.logout);

    var request = http.MultipartRequest("POST", uri);
    request.headers.addAll({
      'Apikey': dataStorage.read('Apikey'),
      'accessToken': dataStorage.read('accessToken'),
    });
    var response = await request.send();
    processIndicator.hide(context);
    return response.stream.transform(utf8.decoder);
  }

  Future<void> checkResponse(response, {context}) async {
    if (response["error_description"] == null ||
        response["error_description"] == 'null') {
      if (response['body'] != null) {
        return response['body'];
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['body']['message']),
        ));
        return response['body'];
        // showErrorDialog(message: response['body']['message']);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(response['error_description']),
      ));
    }
  }

  checkResponse2(dynamic response, {BuildContext? context}) {
    if (response["error_description"] == null) {
      if (response['body']['code'] == 200 ||
          response['body']['code'] == "200") {
        return response['body'];
      } else if (response['body']['code'] == 500 ||
          response['body']['code'] == "500") {
        // showErrorDialog(response['body']['message'], context);
        return response['body'];
      } else {
        // showErrorDialog(response['body']['message'], context);
        return response['body'];
      }
    }
  }

  checkResponseWith500(var response, BuildContext context) {
    if (response["error_description"] == null ||
        response["error_description"] == 'null') {
      if (response['body']['code'] == 200 ||
          response['body']['code'] == "200") {
        return response['body'];
      } else if (response['body']['code'] == 500 ||
          response['body']['code'] == "500") {
        showErrorDialog(response['body']['message'], context);
      } else {
        showErrorDialog(response['body']['message'], context);
      }
    } else {
      showErrorDialog(response['body']['message'], context);
    }
  }

  void showErrorDialog(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        message.toString(),
      ),
    ));
    // ErrorDialog.showErrorDialog(message, context);
    // showDialog(
    //   context: context,
    //   builder: (context) => GlobalErrorPopup(),
    // );
  }
}
