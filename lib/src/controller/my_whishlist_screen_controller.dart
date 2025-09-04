import 'dart:convert';
import 'dart:developer';
import 'package:jas_diamond_app/export.dart';

class MyWhishlistScreenController extends GetxController {
  final NetworkRepository _networkRepository = NetworkRepository();
  ProductListModel? productListModel;
  RxList<ProductListModel> productList = <ProductListModel>[].obs;

  userWishlist(context) async {
    try {
      dynamic response = await _networkRepository.userWishlist();
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          // log(response.toString());
          if (response['code'] == 200) {
            for (var i = 0; i < response["productsArray"].length; i++) {
              productList
                  .add(ProductListModel.fromJson(response["productsArray"][i]));
            }
            update();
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
