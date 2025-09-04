import 'dart:convert';
import 'dart:developer';
import 'package:jas_diamond_app/export.dart';

class HomeScreenController extends GetxController
    // ignore: deprecated_member_use
    with
        // ignore: deprecated_member_use
        SingleGetTickerProviderMixin {
  TabController? tabController;
  final GlobalKey<ScaffoldState> key = GlobalKey();
  final NetworkRepository _networkRepository = NetworkRepository();
  TextEditingController statusController = TextEditingController();
  TextEditingController certificateController = TextEditingController();
  TextEditingController priceFormController = TextEditingController();
  TextEditingController priceToController = TextEditingController();
  TextEditingController caratfromController = TextEditingController();
  TextEditingController carattoController = TextEditingController();
  TextEditingController fromRatioController = TextEditingController();
  TextEditingController toRatioController = TextEditingController();
  TextEditingController fromLengthController = TextEditingController();
  TextEditingController toLengthController = TextEditingController();
  TextEditingController fromWidthController = TextEditingController();
  TextEditingController toWidthController = TextEditingController();
  TextEditingController fromDepthController = TextEditingController();
  TextEditingController toDepthController = TextEditingController();
  TextEditingController fromDepthpercentageController = TextEditingController();
  TextEditingController toDepthpercentageController = TextEditingController();
  TextEditingController fromTabelController = TextEditingController();
  TextEditingController totabelController = TextEditingController();
  TextEditingController toPavillionController = TextEditingController();
  TextEditingController fromPavillionController = TextEditingController();
  TextEditingController fromCrownController = TextEditingController();
  TextEditingController toCrownController = TextEditingController();
  TextEditingController fromPavillionDepthController = TextEditingController();
  TextEditingController toPavillionDepthController = TextEditingController();
  TextEditingController fromCrownHeightController = TextEditingController();
  TextEditingController toCrownHeightController = TextEditingController();
  ProductListModel? productListModel;
  RxList<ProductListModel> productList = <ProductListModel>[].obs;
  ScrollController scrollController = ScrollController();
  int page = 0;
  RxString? total;
  RxString? fluorescenceTo;
  RxString? fluorescenceFrom;
  RxString? gridleTo;
  RxString? gridleFrom;
  RxInt shapeIndex = 0.obs;
  // List selectedColor = [];
  List colorIndex = [];
  List clarityIndex = [];
  List cutIndex = [];
  List symmetryIndex = [];
  List labIndex = [];
  List polishIndex = [];
  List totalPriceList = ['PPC', 'RAP'];
  List fluorescence = ['Any', 'None', 'Faint', 'Medium Strong', 'Very Strong'];
  List gridle = [
    'Any',
    'Extra Thin',
    'Very Thin',
    'Thin',
    'slightly Thick',
    'Thick',
    'Very Thick',
    'Extra Thick'
  ];
  RxList diamondShapeList = [
    {
      'shape': AppAsset.round,
      'title': 'Round',
      'shapeID': 'BR',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.oval,
      'title': 'Oval',
      'shapeID': 'COV',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.cusion,
      'title': 'Cusion',
      'shapeID': 'CU',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.emerald,
      'title': 'Emerald',
      'shapeID': 'EC',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.radiant,
      'title': 'Radiant',
      'shapeID': 'RA',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.heart,
      'title': 'Heart',
      'shapeID': 'HS',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.pear,
      'title': 'Pear',
      'shapeID': 'PR',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.princess,
      'title': 'Princess',
      'shapeID': 'PS',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.oldminers,
      'title': 'Old Miners',
      'shapeID': 'OM',
      'isSelecetd': false
    },
    {
      'shape': AppAsset.marquise,
      'title': 'Marquise',
      'shapeID': 'MQ',
      'isSelecetd': false
    },
  ].obs;
  List colorList = ['Any', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M'];
  List clarityList = [
    'Any',
    'FL',
    'IF',
    'VVS1',
    'VVS2',
    'VS1',
    'VS2',
    'SI1',
    'SI2',
    'I1',
    'I2',
    'I3'
  ];
  List cutList = [
    'Any',
    '8X',
    'Ideal',
    'Excellent',
    'Very Good',
    'Good',
    'Fair',
    'Poor'
  ];
  List polishList = ['Any', 'Excellent', 'Very Good', 'Good', 'Fair', 'Poor'];
  List symmetryList = ['Any', 'Excellent', 'Very Good', 'Good', 'Fair', 'Poor'];
  List labList = ['IGI', 'GCAL', 'GIA', 'EGLUSa', 'AGS', 'None'];

  RxBool isGenralPolish = false.obs;
  @override
  void onInit() {
    super.onInit();
    tabController = TabController(vsync: this, length: 2);
    scrollController = PageController()..addListener(scrollListener);
  }

  logout(context) async {
    try {
      dynamic response = await _networkRepository.logout(context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
         
            Get.snackbar('', response["message"],
                backgroundColor: appColor, colorText: primaryWhite);
            dataStorage.erase();
            Get.offAll(() => const LoginScreen());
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

  Future<void> scrollListener() async {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      page++;
   
      filterProductList();
    } else {}
  }

  filterProductList([context]) async {
    List newdiamondShapeList = [];
    List newcolorList = [];
    List newclarityList = [];
    List newcutList = [];
    List newpolishList = [];
    List newsymmetryList = [];
    List newlabList = [];

    for (var i = 0; i < diamondShapeList.length; i++) {
      if (diamondShapeList[i]['isSelecetd'] == true) {
        newdiamondShapeList.add(diamondShapeList[i]['shapeID']);
      }
    }
    if (colorIndex.isNotEmpty) {
      for (var i = colorIndex.first; i <= colorIndex.last; i++) {
        newcolorList.add(colorList[i]);
      }
    }
    if (clarityIndex.isNotEmpty) {
      for (var i = clarityIndex.first; i <= clarityIndex.last; i++) {
        newclarityList.add(clarityList[i]);
      }
    }
    if (cutIndex.isNotEmpty) {
      for (var i = cutIndex.first; i <= cutIndex.last; i++) {
        newcutList.add(cutList[i]);
      }
    }
    if (polishIndex.isNotEmpty) {
      for (var i = polishIndex.first; i <= polishIndex.last; i++) {
        newpolishList.add(polishList[i]);
      }
    }
    if (symmetryIndex.isNotEmpty) {
      for (var i = symmetryIndex.first; i <= symmetryIndex.last; i++) {
        newsymmetryList.add(symmetryList[i]);
      }
    }
    if (labIndex.isNotEmpty) {
      for (var i = labIndex.first; i <= labIndex.last; i++) {
        newlabList.add(labList[i]);
      }
    }

    Map<String, String> data = {
      'page': page.toString(),
      'limit': 20.toString(),
      'wt_from': caratfromController.text,
      'wt_to': carattoController.text,
      'shape':
          newdiamondShapeList.isNotEmpty ? newdiamondShapeList.toString() : '',
      'certnum': '',
      '_sku': '',
      'search_type': certificateController.text.isNotEmpty
          ? certificateController.text
          : statusController.text,
      'color': newcolorList.isNotEmpty ? newcolorList.toString() : "",
      'clarity': newclarityList.isNotEmpty ? newclarityList.toString() : "",
      'cutgrade': newcutList.isNotEmpty ? newcutList.toString() : '',
      'polish': newpolishList.isNotEmpty ? newpolishList.toString() : '',
      'symmetry': newsymmetryList.isNotEmpty ? newsymmetryList.toString() : '',
      'lab': newlabList.isNotEmpty ? newlabList.toString() : '',
      'from_ratio': fromRatioController.text,
      'to_ratio': toRatioController.text,
      'from_length': fromLengthController.text,
      'to_length': fromLengthController.text,
      'from_width': fromWidthController.text,
      'to_width': toWidthController.text,
      'from_depth': fromDepthController.text,
      'to_depth': toDepthController.text,
      'from_depth_percent': fromDepthpercentageController.text,
      'to_depth_percent': toDepthpercentageController.text,
      'from_table_percent': fromTabelController.text,
      'to_table_percent': totabelController.text,
      'from_crown_angle': fromCrownController.text,
      'to_crown_angle': toCrownController.text,
      'from_pavilion_angle': fromPavillionController.text,
      'to_pavilion_angle': toPavillionController.text,
      'from_pavilion_depth': fromPavillionDepthController.text,
      'to_pavilion_depth': toPavillionDepthController.text,
      'from_crown_height': fromCrownHeightController.text,
      'to_crown_height': toCrownHeightController.text,
      'from_fluorescence':
          fluorescenceFrom != null ? fluorescenceFrom.toString() : '',
      'to_fluorescence':
          fluorescenceTo != null ? fluorescenceTo.toString() : '',
      'cat': "",
      'from_girdle': gridleFrom != null ? gridleFrom.toString() : '',
      'to_girdle': gridleTo != null ? gridleTo.toString() : '',
      'price_type': '',
      'to_price': priceToController.text,
      'from_price': priceFormController.text,
    };

    try {
      dynamic response =
          await _networkRepository.getFilterProductList(data, context);
      response.listen(
        (value) async {
          Map<String, dynamic> response = jsonDecode(value);

          if (response['code'] == 200) {
     
            for (var i = 0; i < response["productsArray"].length; i++) {
              productList
                  .add(ProductListModel.fromJson(response["productsArray"][i]));
            }
            update();
            if (context != null) {
              Get.to(() => const SearchResultScreen());
            }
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
