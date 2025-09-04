import 'dart:convert';

import 'package:jas_diamond_app/export.dart';

class InquiryScreenController extends GetxController{
   final NetworkRepository _networkRepository = NetworkRepository();
     RxList<ProductListModel> productList = <ProductListModel>[].obs;
 
     getInquiry({context, }) async {
 
    try {
      dynamic response =
          await _networkRepository.getUserInquiries();
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
        
            for (var i = 0; i < response["productsArray"].length; i++) {
              productList
                  .add(ProductListModel.fromJson(response["productsArray"][i]));
            }
            update();
            if (context != null) {
              Get.to(() => const SearchResultScreen());
            }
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