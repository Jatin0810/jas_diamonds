import 'package:jas_diamond_app/export.dart';

void main() async {
  await GetStorage.init();
  NetworkDioHttp.setDynamicHeader(endPoint: AppConstants.apiEndPoint);
  runApp(const JasDiamondApp());
}
