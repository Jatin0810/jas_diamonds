import 'dart:convert';

import '../../export.dart';

class LoginController extends GetxController {
  TextEditingController emaiilController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool isRemember = false.obs;
  
  final NetworkRepository _networkRepository = NetworkRepository();




  login({context}) async {
    String uuid = const Uuid().v4().toString();

    Map<String, String> data = {
  
      'username': emaiilController.text.toString().trim(),
      'password': passwordController.text.toString().trim(),
      'remember': isRemember.value.toString(),
      'deviceId': uuid.toString()
    };
    try {
      dynamic response = await _networkRepository.login(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'].toString() == '200') {
            LoginModel loginData = LoginModel.fromJson(response["data"]);

            dataStorage.write('ID', loginData.iD);
            dataStorage.write('user_email', loginData.userEmail);
            dataStorage.write(
                'user_activation_key', loginData.userActivationKey);
            dataStorage.write('display_name', loginData.displayName);
            dataStorage.write('Apikey', response['Apikey']);
            dataStorage.write('accessToken', loginData.accessToken);

            dataStorage.write("isLogging", true);
            await Get.offAll(() => const MainHomeScreen());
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
