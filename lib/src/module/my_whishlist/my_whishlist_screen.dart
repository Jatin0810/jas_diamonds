import 'package:jas_diamond_app/export.dart';
import 'package:url_launcher/url_launcher.dart';

class MyWhishlistScreen extends StatefulWidget {
  const MyWhishlistScreen({Key? key}) : super(key: key);

  @override
  State<MyWhishlistScreen> createState() => _MyWhishlistScreenState();
}

class _MyWhishlistScreenState extends State<MyWhishlistScreen> {
  final homeController = Get.put(HomeScreenController());
  final controller = Get.put(SearchResultController());
  final whishlistController = Get.put(MyWhishlistScreenController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => const MainHomeScreen());
        return true;
      },
      child: GetBuilder<MyWhishlistScreenController>(
        initState: (state) async {
          await whishlistController.userWishlist(context);
          setState(() {});
        },
        // init:
        builder: (whishlistController) => Scaffold(
          key: homeController.key,
          drawer: const Drawer(
            child: DrawerWidget(),
          ),
          appBar: AppBar(
            leading: InkWell(
              onTap: () => homeController.key.currentState?.openDrawer(),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Image.asset(
                  AppAsset.menu,
                  height: 20,
                  width: 20,
                ),
              ),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: Text(
              'My Whishlist',
              style: AppTextStyle.normalBold24
                  .copyWith(fontWeight: FontWeight.w500, fontFamily: 'Butler'),
            ),
          ),
          body: whishlistController.productList.isNotEmpty
              ? Column(
                  children: [
                    height10,
                    Expanded(
                      child: ListView.builder(
                          itemCount: whishlistController.productList.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                Get.to(() => DiamondDetailsScreen(
                                      productId: whishlistController
                                          .productList[index].productId
                                          .toString(),
                                    ));
                              },
                              child: Container(
                                width: Get.width,
                                margin:
                                    const EdgeInsets.symmetric(vertical: 15),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: primaryWhite,
                                  boxShadow: [
                                    BoxShadow(
                                      color: dividerGrey.withOpacity(0.7),
                                      offset: const Offset(0.0, 1.0),
                                      blurRadius: 6.0,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      height: 50,
                                      decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20),
                                            topRight: Radius.circular(20),
                                          ),
                                          color: appColor),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Status',
                                                style: AppTextStyle
                                                    .normalSemiBold12
                                                    .copyWith(
                                                        color: primaryWhite,
                                                        fontSize: 14),
                                              ),
                                              width05,
                                              Text(
                                                whishlistController
                                                    .productList[index].status
                                                    .toString(),
                                                style: AppTextStyle.normalBold14
                                                    .copyWith(
                                                  color: primaryWhite,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            whishlistController
                                                .productList[index].measurements
                                                .toString(),
                                            style: AppTextStyle.normalSemiBold14
                                                .copyWith(color: primaryWhite),
                                          ),
                                          InkWell(
                                            onTap: () async {
                                              if (whishlistController
                                                          .productList[index]
                                                          .videoUrl !=
                                                      null &&
                                                  whishlistController
                                                          .productList[index]
                                                          .videoUrl !=
                                                      '') {
                                                await launchUrl(
                                                  Uri.parse(whishlistController
                                                      .productList[index]
                                                      .videoUrl
                                                      .toString()),
                                                );
                                              }
                                            },
                                            child: Image.asset(
                                              AppAsset.video,
                                              height: 20,
                                              width: 20,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () async {
                                              if (whishlistController
                                                          .productList[index]
                                                          .certificatepdf !=
                                                      null &&
                                                  whishlistController
                                                          .productList[index]
                                                          .certificatepdf !=
                                                      '') {
                                                await launchUrl(
                                                    Uri.parse(
                                                        whishlistController
                                                            .productList[index]
                                                            .certificatepdf
                                                            .toString()),
                                                    mode: LaunchMode
                                                        .externalApplication);
                                              }
                                            },
                                            child: Image.asset(
                                              AppAsset.pdf,
                                              height: 20,
                                              width: 20,
                                            ),
                                          ),
                                          Image.asset(
                                            AppAsset.like,
                                            height: 20,
                                            width: 20,
                                            color: primaryWhite,
                                          ),
                                        ],
                                      ),
                                    ),
                                    height10,
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              height10,
                                              customListTile(
                                                  title: 'Stock',
                                                  value: whishlistController
                                                      .productList[index].name
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Shape',
                                                  value: whishlistController
                                                      .productList[index].shape
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Dep',
                                                  value: whishlistController
                                                      .productList[index].depth
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Tab',
                                                  value: whishlistController
                                                      .productList[index].table
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: '%Rap',
                                                  value: whishlistController
                                                      .productList[index].rap
                                                      .toString()),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              height10,
                                              customListTile(
                                                  title: 'wt',
                                                  value: whishlistController
                                                      .productList[index].weight
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Col',
                                                  value: whishlistController
                                                      .productList[index].color
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Clar',
                                                  value: whishlistController
                                                      .productList[index]
                                                      .clarity
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Cut',
                                                  value: whishlistController
                                                      .productList[index]
                                                      .cutGrade
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Sym',
                                                  value: whishlistController
                                                      .productList[index]
                                                      .symmetry
                                                      .toString()),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              height10,
                                              customListTile(
                                                  title: 'Price PC ',
                                                  // ignore: prefer_interpolation_to_compose_strings
                                                  value: whishlistController
                                                      .productList[index]
                                                      .priceTotal
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Total',
                                                  value: whishlistController
                                                      .productList[index]
                                                      .priceTotal
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Markup',
                                                  value: whishlistController
                                                      .productList[index]
                                                      .markupPrice
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Ratio',
                                                  value: whishlistController
                                                      .productList[index].ratio
                                                      .toString()),
                                              height10,
                                              customListTile(
                                                  title: 'Lab',
                                                  value: whishlistController
                                                      .productList[index].lab
                                                      .toString()),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    height25,
                                  ],
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                )
              : const SizedBox(),
        ),
      ),
    );
  }

  Widget customListTile({
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: AppTextStyle.normalSemiBold16.copyWith(color: lightGrey),
        ),
        width05,
        SizedBox(
          width: 55,
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
          ),
        ),
      ],
    );
  }
}
