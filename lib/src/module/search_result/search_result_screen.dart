import 'package:jas_diamond_app/export.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchResultScreen extends StatefulWidget {
  const SearchResultScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen> {
  final controller = Get.put(SearchResultController());
  final homecontroller = Get.put(HomeScreenController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      initState: (state) {},
      builder: (homecontroller) => Scaffold(
        appBar: AppBar(
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: primaryBlack,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Column(
            children: [
              Text(
                'Diamonds',
                style: AppTextStyle.normalBold24.copyWith(
                    fontWeight: FontWeight.w500, fontFamily: 'Butler'),
              ),
              Text(
                '${homecontroller.productList.length} result',
                style: AppTextStyle.normalRegular16
                    .copyWith(color: grey, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            height25,
            Expanded(
              child: ListView.builder(
                  controller: homecontroller.scrollController,
                  itemCount: homecontroller.productList.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.to(() => DiamondDetailsScreen(
                              productId: homecontroller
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
                                        homecontroller.productList[index].status
                                            .toString(),
                                        style:
                                            AppTextStyle.normalBold14.copyWith(
                                          color: primaryWhite,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    homecontroller
                                        .productList[index].measurements
                                        .toString(),
                                    style: AppTextStyle.normalSemiBold14
                                        .copyWith(color: primaryWhite),
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      if (homecontroller.productList[index]
                                                  .videoUrl !=
                                              null &&
                                          homecontroller.productList[index]
                                                  .videoUrl !=
                                              '') {
                                        await launchUrl(
                                          Uri.parse(homecontroller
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
                                        if (homecontroller
                                                          .productList[index]
                                                          .certificatepdf !=
                                                      null &&
                                                  homecontroller
                                                          .productList[index]
                                                          .certificatepdf !=
                                                      '') {
                                                await launchUrl(
                                                    Uri.parse(
                                                        homecontroller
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
                                  InkWell(
                                    onTap: () {
                                      controller.addWhishList(
                                          context: context,
                                          productId: homecontroller
                                              .productList[index].productId
                                              .toString());
                                    },
                                    child: Image.asset(
                                      AppAsset.like,
                                      height: 20,
                                      width: 20,
                                      color: primaryWhite,
                                    ),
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
                                          value: homecontroller
                                              .productList[index].name
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Shape',
                                          value: homecontroller
                                              .productList[index].shape
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Dep',
                                          value: homecontroller
                                              .productList[index].depth
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Tab',
                                          value: homecontroller
                                              .productList[index].table
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: '%Rap',
                                          value: homecontroller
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
                                          value: homecontroller
                                              .productList[index].weight
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Col',
                                          value: homecontroller
                                              .productList[index].color
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Clar',
                                          value: homecontroller
                                              .productList[index].clarity
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Cut',
                                          value: homecontroller
                                              .productList[index].cutGrade
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Sym',
                                          value: homecontroller
                                              .productList[index].symmetry
                                              .toString()),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      height10,
                                      customListTile(
                                          title: 'Price PC ',
                                          value: homecontroller
                                              .productList[index].priceTotal
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Total',
                                          value: homecontroller
                                              .productList[index].priceTotal
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Markup',
                                          value: homecontroller
                                              .productList[index].markupPrice
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Ratio',
                                          value: homecontroller
                                              .productList[index].ratio
                                              .toString()),
                                      height10,
                                      customListTile(
                                          title: 'Lab',
                                          value: homecontroller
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
