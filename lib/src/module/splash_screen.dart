import 'dart:async';


import '/export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);
  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    startTime();
  }

  startTime() async {
    return Timer(const Duration(seconds: 5), () {
      Get.offAll(
        () => // const LoginScreen()
            dataStorage.read("isLogging") == true
                ? const MainHomeScreen()
                : const LoginScreen(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppAsset.logo), fit: BoxFit.cover)),
    );
  }
}
