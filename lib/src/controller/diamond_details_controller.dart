import 'dart:convert';
import 'dart:developer';

import '../../export.dart';
// import 'package:jas_diamond_app/export.dart';

class DiamondDetailsController extends GetxController {
  Rx<DiamondDetailsModel> diamondDetailsModel = DiamondDetailsModel().obs;
  final NetworkRepository _networkRepository = NetworkRepository();

  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController commentController = TextEditingController();
  getDiamondDetails(productId) async {
    Map<String, String> data = {'post_id': productId.toString()};
    log(data.toString());
    try {
      dynamic response = await _networkRepository.getDiamondDetails(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          if (response['code'] == 200) {
            diamondDetailsModel.value =
                DiamondDetailsModel.fromJson(response['data']);
          } else {
            Get.snackbar(response["message"], response['error'],
                backgroundColor: appColor, colorText: primaryWhite);
          }
          update();
        },
      );
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }

  setRequest({context, productId, requestFor, recipientComment}) async {
    Map<String, String> data = {
      'productid': productId.toString(),
      'request_for ': requestFor,
      'recipient_comment ': recipientComment
    };

    try {
      dynamic response = await _networkRepository.setInquiry(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          Get.back();
          Get.snackbar(response["message"], response['error'],
              backgroundColor: appColor, colorText: primaryWhite);

          update();
        },
      );
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }

  sendEmailProductDetails({
    context,
    productId,
  }) async {
    Map<String, String> data = {
      'productid': productId,
      'recipient_email': emailController.text.toString().trim(),
      'recipient_subject': subjectController.text.toString().trim(),
      'recipient_comment': commentController.text.toString().trim(),
      'file_type': 'pdf'
    };

    try {
      dynamic response =
          await _networkRepository.emailProductDetails(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          emailController.clear();
          subjectController.clear();
          commentController.clear();
          Get.back();
          Get.snackbar(response["message"], response['error'],
              backgroundColor: appColor, colorText: primaryWhite);

          update();
        },
      );
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }
}
