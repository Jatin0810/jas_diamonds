import 'dart:convert';

import 'package:jas_diamond_app/export.dart';

class SearchResultController extends GetxController {

  // List search
  final NetworkRepository _networkRepository = NetworkRepository();
  addWhishList({context, productId}) async {
    Map<String, String> data = {
      'productid': productId,
    };
    try {
      dynamic response = await _networkRepository.addWhishlist(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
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
