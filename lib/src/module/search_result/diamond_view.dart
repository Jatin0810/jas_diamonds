import 'package:jas_diamond_app/export.dart';


class DiamondView extends StatefulWidget {
  const DiamondView({Key? key}) : super(key: key);

  @override
  State<DiamondView> createState() => _DiamondViewState();
}

class _DiamondViewState extends State<DiamondView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: const WebView(
          javascriptMode: JavascriptMode.unrestricted,
          zoomEnabled: true,
          initialUrl: 'https://v360.in/1373/vision360.html?d=85151',
        ),
      ),
    );
  }
}
