import 'package:jas_diamond_app/export.dart';

class DiamondDetailsScreen extends StatefulWidget {
  final String productId;
  const DiamondDetailsScreen({Key? key, required this.productId})
      : super(key: key);

  @override
  State<DiamondDetailsScreen> createState() => _DiamondDetailsScreenState();
}

class _DiamondDetailsScreenState extends State<DiamondDetailsScreen> {
  final controller = Get.put(DiamondDetailsController());
  static Circle processIndicator = Circle();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiamondDetailsController>(
      initState: (state) {
        controller.getDiamondDetails(widget.productId);
      },
      builder: (controller) => Scaffold(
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
          title: Text(
            'Diamond Details',
            style: AppTextStyle.normalBold24
                .copyWith(fontWeight: FontWeight.w500, fontFamily: 'Butler'),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              child: Text(
                'SAVE',
                style: AppTextStyle.normalBold16.copyWith(color: appColor),
              ),
            )
          ],
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: Obx(
          () => controller.diamondDetailsModel.value.name != null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        height25,
                        InkWell(
                          onTap: () {
                            showModalBottomSheet(
                                enableDrag: false,
                                isDismissible: false,
                                isScrollControlled: false,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30)),
                                ),
                                context: context,
                                builder: (BuildContext context) {
                                  return ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(30),
                                        topRight: Radius.circular(30)),
                                    child: WebView(
                                      javascriptMode:
                                          JavascriptMode.unrestricted,
                                      zoomEnabled: true,
                                      initialUrl: controller.diamondDetailsModel
                                              .value.videoUrl ??
                                          'https://v360.in/1373/vision360.html?d=85151',
                                      onPageStarted: (String url) {
                                        processIndicator.show(context);
                                      },
                                      onPageFinished: (String url) {
                                        processIndicator.hide(context);
                                      },
                                    ),
                                  );
                                });
                          },
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: (controller.diamondDetailsModel.value
                                              .diamondImage !=
                                          null &&
                                      controller.diamondDetailsModel.value
                                          .diamondImage!.isNotEmpty)
                                  ? Image.network(
                                      controller.diamondDetailsModel.value
                                          .diamondImage
                                          .toString(),
                                      height: 250,
                                      width: Get.width,
                                      fit: BoxFit.fill,
                                    )
                                  : Image.asset(AppAsset.diamond)),
                        ),
                        height15,
                        Row(
                          children: [
                            Text(
                              controller.diamondDetailsModel.value.name
                                  .toString(),
                              style: AppTextStyle.normalBold14,
                            ),
                            const Spacer(),
                            Text(
                              'Status',
                              style: AppTextStyle.normalSemiBold18
                                  .copyWith(color: greyText.withOpacity(0.5)),
                            ),
                            width15,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: yellow),
                              child: Text(
                                controller.diamondDetailsModel.value.status
                                    .toString(),
                                style: AppTextStyle.normalBold16
                                    .copyWith(color: primaryWhite),
                              ),
                            )
                          ],
                        ),
                        height10,
                        Row(
                          children: [
                            Text(
                              'Total ',
                              style: AppTextStyle.normalBold20
                                  .copyWith(color: lightGrey),
                            ),
                            Text(
                              controller.diamondDetailsModel.value.priceTotal
                                  .toString(),
                              style: AppTextStyle.normalBold24
                                  .copyWith(color: darkGrey),
                            )
                          ],
                        ),
                        height10,
                        Row(
                          children: [
                            Text(
                              'Meas  ',
                              style: AppTextStyle.normalBold14
                                  .copyWith(color: greyText.withOpacity(0.5)),
                            ),
                            Text(
                              controller.diamondDetailsModel.value.measurements
                                  .toString(),
                              style: AppTextStyle.normalBold14
                                  .copyWith(color: darkGrey),
                            )
                          ],
                        ),
                        height20,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          decoration: BoxDecoration(
                              color: whiteColor,
                              border: Border.all(color: greyAppcolor)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customListTile(
                                      title: 'P/ct',
                                      value: controller
                                          .diamondDetailsModel.value.pCt
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: '%Rap',
                                      value: controller
                                          .diamondDetailsModel.value.rap
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Markup',
                                      value: controller
                                          .diamondDetailsModel.value.markupPrice
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Shape',
                                      value: controller
                                          .diamondDetailsModel.value.shape
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Weight',
                                      value: controller
                                          .diamondDetailsModel.value.weight
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Color',
                                      value: controller
                                          .diamondDetailsModel.value.color
                                          .toString()),
                                  height25,
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customListTile(
                                      title: 'Clarity',
                                      value: controller
                                          .diamondDetailsModel.value.clarity
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Ratio',
                                      value: controller
                                          .diamondDetailsModel.value.ratio
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Depth',
                                      value: controller
                                          .diamondDetailsModel.value.depth
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Table',
                                      value: controller
                                          .diamondDetailsModel.value.table
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Fluor',
                                      value: controller
                                          .diamondDetailsModel.value.fluoresence
                                          .toString()),
                                  height25,
                                  customListTile(
                                      title: 'Stock#', value: '1278B'),
                                  height25,
                                ],
                              ),
                            ],
                          ),
                        ),
                        height25,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          decoration: BoxDecoration(
                              color: whiteColor,
                              border: Border.all(
                                  color: lightGrey.withOpacity(0.2))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cert Comments',
                                style: AppTextStyle.normalSemiBold16
                                    .copyWith(color: lightGrey),
                              ),
                              height15,
                              Container(
                                width: Get.width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 20),
                                decoration: BoxDecoration(
                                    border: Border.all(color: greyAppcolor),
                                    borderRadius: BorderRadius.circular(5)),
                                child: Text(
                                  controller.diamondDetailsModel.value
                                              .certComments !=
                                          null
                                      ? controller.diamondDetailsModel.value
                                          .certComments
                                          .toString()
                                      : 'Comment',
                                  style: AppTextStyle.normalSemiBold13.copyWith(
                                    color: lightGrey,
                                  ),
                                ),
                              ),
                              height20,
                              Text(
                                'Remarks',
                                style: AppTextStyle.normalSemiBold16
                                    .copyWith(color: lightGrey),
                              ),
                              height15,
                              Container(
                                width: Get.width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 20),
                                decoration: BoxDecoration(
                                    border: Border.all(color: greyAppcolor),
                                    borderRadius: BorderRadius.circular(5)),
                                child: Text(
                                  controller.diamondDetailsModel.value
                                              .remarks !=
                                          null
                                      ? controller
                                          .diamondDetailsModel.value.remarks
                                          .toString()
                                      : 'Remarks',
                                  style: AppTextStyle.normalSemiBold13.copyWith(
                                    color: lightGrey,
                                  ),
                                ),
                              ),
                              height25,
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            builder: ((context) {
                                              return emailBottomSheet();
                                            }));
                                      },
                                      child: Container(
                                        height: 50,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: appColor),
                                        child: Center(
                                          child: Text(
                                            'E-MAIL',
                                            style: AppTextStyle.normalBold18
                                                .copyWith(color: primaryWhite),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  width20,
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            builder: (context) {
                                              return SizedBox(
                                                height: 150,
                                                width: Get.width,
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 10),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      const Text(
                                                        'Request For:',
                                                        style: AppTextStyle
                                                            .normalBold16,
                                                      ),
                                                      height15,
                                                      Row(
                                                        children: [
                                                          primeryTextButton(
                                                              title: 'Hold',
                                                              ontap: () {
                                                                controller.setRequest(
                                                                    context:
                                                                        context,
                                                                    productId:
                                                                        widget
                                                                            .productId,
                                                                    recipientComment:
                                                                        '',
                                                                    requestFor:
                                                                        'Hold');
                                                              }),
                                                          width10,
                                                          primeryTextButton(
                                                              title: 'Memo',
                                                              ontap: () {
                                                                controller.setRequest(
                                                                    context:
                                                                        context,
                                                                    productId:
                                                                        widget
                                                                            .productId,
                                                                    recipientComment:
                                                                        '',
                                                                    requestFor:
                                                                        'Memo');
                                                              }),
                                                          width10,
                                                          primeryTextButton(
                                                              title: 'Purchase',
                                                              ontap: () {
                                                                controller.setRequest(
                                                                    context:
                                                                        context,
                                                                    productId:
                                                                        widget
                                                                            .productId,
                                                                    recipientComment:
                                                                        '',
                                                                    requestFor:
                                                                        'Purchase');
                                                              }),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            });
                                      },
                                      child: Container(
                                        height: 50,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: appColor),
                                        child: Center(
                                          child: Text(
                                            'REQUEST',
                                            style: AppTextStyle.normalBold18
                                                .copyWith(color: primaryWhite),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const Center(
                  child: CircularProgressIndicator(
                    color: appColor,
                  ),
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
          style: AppTextStyle.normalSemiBold16
              .copyWith(color: lightGrey.withOpacity(0.7)),
        ),
        width20,
        Text(
          value,
          style: AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
        ),
      ],
    );
  }

  Widget emailBottomSheet() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'E-mail Address :',
            style: AppTextStyle.normalRegular16.copyWith(
                color: darkGrey.withOpacity(0.8), fontWeight: FontWeight.w600),
          ),
          height10,
          TextFormFieldWidget(
            inputBorder: outlineInputBorder,
            controller: controller.emailController,
            filledColor: primaryWhite,
            hintStyle: AppTextStyle.normalSemiBold16
                .copyWith(color: darkGrey.withOpacity(0.5)),
          ),
          height15,
          Text(
            'Subject :',
            style: AppTextStyle.normalRegular16.copyWith(
                color: darkGrey.withOpacity(0.8), fontWeight: FontWeight.w600),
          ),
          height10,
          TextFormFieldWidget(
            inputBorder: outlineInputBorder,
            controller: controller.subjectController,
            filledColor: primaryWhite,
            hintText: 'Inventory information',
            hintStyle: AppTextStyle.normalSemiBold16
                .copyWith(color: darkGrey.withOpacity(0.5)),
          ),
          height15,
          Text(
            'Comments :',
            style: AppTextStyle.normalRegular16.copyWith(
                color: darkGrey.withOpacity(0.8), fontWeight: FontWeight.w600),
          ),
          height10,
          TextFormFieldWidget(
            inputBorder: outlineInputBorder,
            controller: controller.commentController,
            filledColor: primaryWhite,
            maxLines: 5,
            hintStyle: AppTextStyle.normalSemiBold16
                .copyWith(color: darkGrey.withOpacity(0.5)),
          ),
          height15,
          primeryTextButton(
              title: 'Send',
              ontap: () {
                controller.sendEmailProductDetails(
                    context: context, productId: widget.productId);
              })
        ],
      ),
    );
  }

  Widget primeryTextButton({required String title, ontap}) {
    return Expanded(
      child: InkWell(
        onTap: ontap,
        child: Container(
          height: 50,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5), color: appColor),
          child: Center(
            child: Text(
              title,
              style: AppTextStyle.normalBold18.copyWith(color: primaryWhite),
            ),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(5.0),
    borderSide: const BorderSide(color: greyAppcolor),
  );
}
