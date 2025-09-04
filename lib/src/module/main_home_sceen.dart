import 'package:jas_diamond_app/export.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  final MainHomeScreenController mainHomeScreenController =
      Get.put(MainHomeScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: GetBuilder<MainHomeScreenController>(
          builder: ((controller) => PageView(
                controller: controller.pageController,
                physics: const NeverScrollableScrollPhysics(),
                // scrollDirection: Axis.horizontal,
                children: const [
                  HomeScreen(),
                ],
              )),
        ));
  }
}
