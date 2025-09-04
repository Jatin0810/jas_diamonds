import 'package:jas_diamond_app/export.dart';

final dataStorage = GetStorage();

class JasDiamondApp extends StatefulWidget {
  const JasDiamondApp({Key? key}) : super(key: key);

  @override
  State<JasDiamondApp> createState() => _JasDiamondAppState();
}

final GlobalKey<NavigatorState> navigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "navigator");

class _JasDiamondAppState extends State<JasDiamondApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: backgroundColor,
        fontFamily: 'montserrat',
      ),
      home: const SplashScreen(),
    );
  }
}
