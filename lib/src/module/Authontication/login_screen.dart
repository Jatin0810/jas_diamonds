
import 'dart:developer';

import '../../../export.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
        body: Form(
      key: controller.formKey,
      child: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
            image: DecorationImage(
          image: AssetImage(AppAsset.loginBackGround),
        )),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Login Account',
                  style:
                      AppTextStyle.normalBold26.copyWith(fontFamily: 'Butler'),
                ),
                width10,
                Image.asset(
                  AppAsset.user,
                  height: 26,
                  width: 26,
                )
              ],
            ),
            height5,
            Text(
              'Welcome back to your account !',
              style: AppTextStyle.normalSemiBold20.copyWith(color: grey),
            ),
            height25,
            TextFormFieldWidget(
              hintText: 'Email',
              controller: controller.emaiilController,
              keyboardType: TextInputType.emailAddress,
              hintStyle:
                  AppTextStyle.normalSemiBold16.copyWith(color: greyText),
              validator: (value) => Validators.validateEmail(value!.trim()),
            ),
            height20,
            TextFormFieldWidget(
              hintText: 'Password',
              controller: controller.passwordController,
              obscureText: true,
              maxLines: 1,
              keyboardType: TextInputType.visiblePassword,
              hintStyle:
                  AppTextStyle.normalSemiBold16.copyWith(color: greyText),
              validator: (value) => Validators.validatePassword(value!.trim()),
            ),
            height20,
            Row(
              children: [
                Obx(
                  () => Radio(
                      value: controller.isRemember.value,
                      activeColor: grey,
                      groupValue: true,
                      onChanged: (isSelcet) {
                        controller.isRemember.value = true;
                      }),
                ),
                // width10,
                Text(
                  'Remember me',
                  style: AppTextStyle.normalSemiBold16
                      .copyWith(fontWeight: FontWeight.w400),
                ),
              ],
            ),
            height25,
            UIInterface.appButton(
                title: 'LOGIN',
                onTap: () {
                  if (controller.formKey.currentState!.validate()) {
                    controller.login(context: context);
                  }
                }),
            height20,
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Get.to(() =>const ForgetPasswordScreen());
                },
                child: Text(
                  'Forgot Password?',
                  style: AppTextStyle.normalBold18
                      .copyWith(fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
