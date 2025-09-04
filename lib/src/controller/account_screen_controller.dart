import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:jas_diamond_app/export.dart';

class AccountScreenController extends GetxController
    with
        // ignore: deprecated_member_use
        SingleGetTickerProviderMixin {
  TabController? tabController;
  CameraController? cameraController;
  final NetworkRepository _networkRepository = NetworkRepository();
  dynamic cameraValue;
  XFile? imageFile;
  final ImagePicker picker = ImagePicker();
  Rx<GetUserAccountDetails> accountDetails = GetUserAccountDetails().obs;
  Rx<GetUserAddresses> userAddress = GetUserAddresses().obs;
  Rx<UserCompanyInfoModel> userCompanyInfo = UserCompanyInfoModel().obs;

  //address Controller
  TextEditingController billingaddress1 = TextEditingController();
  TextEditingController billingaddress2 = TextEditingController();
  TextEditingController billingpostcode = TextEditingController();
  TextEditingController billingcity = TextEditingController();
  TextEditingController billingstate = TextEditingController();
  TextEditingController billingcountry = TextEditingController();
  TextEditingController shippingaddress1 = TextEditingController();
  TextEditingController shippingaddress2 = TextEditingController();
  TextEditingController shippingcity = TextEditingController();
  TextEditingController shippingpostcode = TextEditingController();
  TextEditingController shippingstate = TextEditingController();
  TextEditingController shippingcountry = TextEditingController();

  //personalInfoWidget Controller
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController personalCompanyNameController = TextEditingController();
  TextEditingController personalEmailController = TextEditingController();
  TextEditingController passwordController =
      TextEditingController(text: '*******');

  //CompanyInfoWidget Controller
  TextEditingController jbrController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController commentsController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController contactPersonController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController markupController = TextEditingController();

  // change password
  TextEditingController oldPaswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getUserCompanyInfo();
    callInit();
    userAccountDetails();
    getUserAddresses();
    tabController = TabController(vsync: this, length: 3);
  }

  callInit() {
    availableCameras().then((value) {
      cameraValue = value;
    }).then(
      (value) async {
        cameraController = CameraController(
          cameraValue[0],
          ResolutionPreset.max,
        );

        await cameraController!.initialize().then(
          (_) {
            WidgetsBinding.instance.addPostFrameCallback((_) => update());
            cameraController!.lockCaptureOrientation();
          },
        );
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => update());
  }

  userAccountDetails() async {
    Map<String, String> data = {
      'userId': dataStorage.read('ID').toString(),
    };
    try {
      dynamic response = await _networkRepository.getUserAccountDetails(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          log(response.toString());
          if (response['code'] == 200) {
            accountDetails.value =
                GetUserAccountDetails.fromJson(response['data']);
            dataStorage.write('imageUrl', response['data']['photo'].toString());
            firstNameController.text =
                accountDetails.value.firstName.toString();
            lastNameController.text = accountDetails.value.lastName.toString();
            displayNameController.text =
                accountDetails.value.displayName.toString();
            personalCompanyNameController.text =
                accountDetails.value.billingCompany.toString();
            personalEmailController.text =
                accountDetails.value.email.toString();

            update();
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

  addUserAddress(context) async {
    Map<String, String> data = userAddress.toJson();
    try {
      dynamic response =
          await _networkRepository.addUserAddresses(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
            userAddress.value = GetUserAddresses.fromJson(response['data']);
            getUserAddresses();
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

  saveUserAcoountDetails(context) async {
    Map<String, String> data = {
      'first_name': firstNameController.text.toString().trim(),
      'last_name': lastNameController.text.toString().trim(),
      'display_name': displayNameController.text.toString().trim(),
      'billing_company': companyNameController.text.toString().trim()
    };
    try {
      dynamic response =
          await _networkRepository.saveUserAcoountDetails(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);
          log(response.toString());
          if (response['code'] == 200) {
            Get.snackbar('Success', 'Your Profile Update!',
                backgroundColor: appColor, colorText: primaryWhite);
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

  changePasswod() async {
    Map<String, String> data = {
      'old_password': oldPaswordController.text.toString(),
      'new_password': newPasswordController.text.toString(),
      'confirm_password': confirmPasswordController.text.toString()
    };
    try {
      dynamic response = await _networkRepository.changePasswod(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
            Get.back();
            Get.snackbar('', response["message"],
                backgroundColor: appColor, colorText: primaryWhite);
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

  uploadProfileImage() async {
    try {
      dynamic response = await _networkRepository.uploadProfileImage(
        File(imageFile!.path),
        AppConstants.apiEndPoint + AppConstants.updateUserProfile,
        'user_pic_url',
      );
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          log(response.toString());
          if (response['code'] == 200) {
            dataStorage.write('imageUrl', response['imageUrl'].toString());

            Get.snackbar('Sucess', response["message"],
                backgroundColor: appColor, colorText: primaryWhite);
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

  getUserAddresses() async {
    Map<String, String> data = {
      'userId': dataStorage.read('ID').toString(),
    };
    try {
      dynamic response = await _networkRepository.getUserAddresses(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
            userAddress.value = GetUserAddresses.fromJson(response['data']);
            billingaddress1.text = userAddress.value.billingAddress1 ?? '';
            billingaddress2.text = userAddress.value.billingAddress2 ?? '';
            billingcity.text = userAddress.value.billingCity ?? '';
            billingpostcode.text = userAddress.value.billingPostcode ?? '';
            billingstate.text = userAddress.value.billingState ?? '';
            billingcountry.text = userAddress.value.billingCountry ?? '';
            shippingaddress1.text = userAddress.value.shippingAddress1 ?? '';
            shippingaddress2.text = userAddress.value.shippingAddress2 ?? '';
            shippingcity.text = userAddress.value.shippingCity ?? '';
            shippingpostcode.text = userAddress.value.shippingPostcode ?? '';
            shippingstate.text = userAddress.value.billingState ?? '';
            shippingcountry.text = userAddress.value.billingCountry ?? '';
            update();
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

  getUserCompanyInfo() async {
    Map<String, String> data = {
      'userId': dataStorage.read('ID').toString(),
    };
    try {
      dynamic response = await _networkRepository.getUserCompanyInfo(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
            userCompanyInfo.value =
                UserCompanyInfoModel.fromJson(response['data']);
            jbrController.text = userCompanyInfo.value.userJBTNumber.toString();
            taxIdController.text = userCompanyInfo.value.userTaxId.toString();
            yearController.text =
                userCompanyInfo.value.yearsInBusiness.toString();
            commentsController.text = userCompanyInfo.value.comment.toString();
            companyNameController.text =
                userCompanyInfo.value.refCompanyName1.toString();
            contactPersonController.text =
                userCompanyInfo.value.refContactName1.toString();
            emailController.text = userCompanyInfo.value.refEmail1.toString();
            phoneController.text = userCompanyInfo.value.refPhone1.toString();
            markupController.text = userCompanyInfo.value.markup.toString();
            update();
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

  saveUserCompanyDetails() async {
    Map<String, String> data = userCompanyInfo.toJson();
    try {
      dynamic response = await _networkRepository.saveUserCompanyDetails(data);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
            userCompanyInfo.value =
                UserCompanyInfoModel.fromJson(response['data']);
            Get.snackbar(response["message"], 'Company Information Updated!',
                backgroundColor: appColor, colorText: primaryWhite);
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
}
