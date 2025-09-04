import 'dart:convert';
import 'dart:developer';

import 'package:jas_diamond_app/export.dart';

class ForgetPasswordScreenController extends GetxController {
  TextEditingController emaiilController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final NetworkRepository _networkRepository = NetworkRepository();

  forgetPassword({context}) async {
    Map<String, String> data = {
      'user_email': emaiilController.text.toString().trim()
    };
    try {
      dynamic response = await _networkRepository.forgetPassword(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
       
          if (response['code'].toString() == '200') {
            Get.back();
            Get.snackbar('Sucess', response['message'],
                backgroundColor: appColor, colorText: primaryWhite);
          } else {
            Get.snackbar(response["message"], response['error'],
                backgroundColor: appColor, colorText: primaryWhite);
          }
        },
      );
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }
}
