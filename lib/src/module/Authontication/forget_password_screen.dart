import 'package:jas_diamond_app/export.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final controller = Get.put(ForgetPasswordScreenController());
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
                  'Forget Password',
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
            height10,
            Text(
              'Enter your email address to retrieve your password',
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
            height25,
            UIInterface.appButton(
                title: 'SUBMIT',
                onTap: () {
                  if (controller.formKey.currentState!.validate()) {
                    controller.forgetPassword(context: context);
                  }
                }),
          ],
        ),
      ),
    ));
  }
}
