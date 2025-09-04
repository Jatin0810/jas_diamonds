import 'package:jas_diamond_app/export.dart';
import 'package:url_launcher/url_launcher.dart';

class MyInquiryScreen extends StatefulWidget {
  const MyInquiryScreen({Key? key}) : super(key: key);

  @override
  State<MyInquiryScreen> createState() => _MyInquiryScreenState();
}

class _MyInquiryScreenState extends State<MyInquiryScreen> {
  final homeController = Get.put(HomeScreenController());
  final controller = Get.put(InquiryScreenController());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => const MainHomeScreen());
        return true;
      },
      child: Scaffold(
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
            'My Inquiry',
            style: AppTextStyle.normalBold24
                .copyWith(fontWeight: FontWeight.w500, fontFamily: 'Butler'),
          ),
        ),
        body: GetBuilder<InquiryScreenController>(
          initState: (state) async {
            await controller.getInquiry();
          },
          builder: (controller) => Column(
            children: [
              height10,
              Expanded(
                child: ListView.builder(
                    itemCount: controller.productList.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Get.to(() => DiamondDetailsScreen(
                                productId: controller
                                    .productList[index].productId
                                    .toString(),
                              ));
                        },
                        child: Container(
                          width: Get.width,
                          margin: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: primaryWhite,
                            borderRadius: BorderRadius.circular(30),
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
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Status',
                                          style: AppTextStyle.normalSemiBold12
                                              .copyWith(
                                                  color: primaryWhite,
                                                  fontSize: 14),
                                        ),
                                        width05,
                                        Text(
                                          controller.productList[index].status
                                              .toString(),
                                          style: AppTextStyle.normalBold14
                                              .copyWith(
                                            color: primaryWhite,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      controller.productList[index].measurements
                                          .toString(),
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.normalSemiBold14
                                          .copyWith(color: primaryWhite),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        if (controller.productList[index]
                                                    .videoUrl !=
                                                null &&
                                            controller.productList[index]
                                                    .videoUrl !=
                                                '') {
                                          await launchUrl(
                                            Uri.parse(controller
                                                .productList[index].videoUrl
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
                                        if (controller.productList[index]
                                                    .certificatepdf !=
                                                null &&
                                            controller.productList[index]
                                                    .certificatepdf !=
                                                '') {
                                          await launchUrl(
                                              Uri.parse(controller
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
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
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
                                            value: controller
                                                .productList[index].name
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Shape',
                                            value: controller
                                                .productList[index].shape
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Dep',
                                            value: controller
                                                .productList[index].depth
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Tab',
                                            value: controller
                                                .productList[index].table
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: '%Rap',
                                            value: controller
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
                                            value: controller
                                                .productList[index].weight
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Col',
                                            value: controller
                                                .productList[index].color
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Clar',
                                            value: controller
                                                .productList[index].clarity
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Cut',
                                            value: controller
                                                .productList[index].cutGrade
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Sym',
                                            value: controller
                                                .productList[index].symmetry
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
                                            value: '\$' +
                                                controller.productList[index]
                                                    .priceTotal
                                                    .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Total',
                                            value: controller
                                                .productList[index].priceTotal
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Markup',
                                            value: controller
                                                .productList[index].markupPrice
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Ratio',
                                            value: controller
                                                .productList[index].ratio
                                                .toString()),
                                        height10,
                                        customListTile(
                                            title: 'Lab',
                                            value: controller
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
          ),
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
