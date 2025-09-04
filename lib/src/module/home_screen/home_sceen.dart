import 'dart:developer';

import 'package:jas_diamond_app/export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.put(HomeScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.key,
      drawer: const Drawer(
        child: DrawerWidget(),
      ),
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'Stone Search',
            style: AppTextStyle.normalBold24
                .copyWith(fontWeight: FontWeight.w500, fontFamily: 'Butler'),
          ),
          centerTitle: true,
          actions: [
            Image.asset(
              AppAsset.like,
              height: 25,
              width: 25,
            ),
            width10,
            Image.asset(
              AppAsset.notification,
              height: 20,
              width: 20,
            ),
            width15,
          ],
          leading: Padding(
            padding: const EdgeInsets.all(15),
            child: InkWell(
              onTap: () {
                controller.key.currentState?.openDrawer();
              },
              child: Image.asset(
                AppAsset.menu,
                height: 20,
                width: 20,
              ),
            ),
          )),
      body: Column(
        children: [
          TabBar(
            controller: controller.tabController,
            indicatorPadding:
                const EdgeInsets.only(top: 48, left: 20, right: 20),
            padding: EdgeInsets.zero,
            labelPadding: const EdgeInsets.only(left: 0.0, right: 0.0),
            indicator: const ShapeDecoration(
              shape: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: appColor, width: 3, style: BorderStyle.solid)),
            ),
            labelColor: appColor,
            labelStyle:
                AppTextStyle.normalBold18.copyWith(fontWeight: FontWeight.w500),
            unselectedLabelColor: grey,
            tabs: const [
              Tab(
                text: 'Lab Grown Diamonds',
              ),
              Tab(
                text: 'Mined Diamonds',
              ),
            ],
          ),
          Container(
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey.withOpacity(0.1),
                    width: 0.6,
                  ),
                ),
              )),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                labGrownDiamond(),
                labGrownDiamond(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget labGrownDiamond() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          height10,
          headingText(title: 'Search By'),
          height10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                    child: TextFormFieldWidget(
                  inputBorder: outlineInputBorder,
                  controller: controller.certificateController,
                  hintText: 'Certificate',
                  hintStyle:
                      AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
                )),
                width15,
                Expanded(
                    child: TextFormFieldWidget(
                  controller: controller.statusController,
                  inputBorder: outlineInputBorder,
                  hintText: 'Status',
                  hintStyle:
                      AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
                )),
              ],
            ),
          ),
          height10,
          UIInterface.horizontalDivider(),
          height10,
          headingText(title: 'Shape'),
          height10,
          SizedBox(
            height: 130,
            child: ListView.builder(
                itemCount: controller.diamondShapeList.length,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(
                        () => InkWell(
                          onTap: () {
                            controller.diamondShapeList[index]['isSelecetd'] =
                                !controller.diamondShapeList[index]
                                    ['isSelecetd'];

                            setState(() {});
                          },
                          child: Container(
                            height: 100,
                            width: 100,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: controller.diamondShapeList[index]
                                          ['isSelecetd'] ==
                                      true
                                  ? appColor
                                  : primaryWhite,
                              border: Border.all(color: lightGrey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(
                                controller.diamondShapeList[index]['shape'],
                                color: controller.diamondShapeList[index]
                                            ['isSelecetd'] ==
                                        true
                                    ? whiteColor
                                    : darkGrey),
                          ),
                        ),
                      ),
                      height5,
                      Text(
                        controller.diamondShapeList[index]['title'],
                        style: AppTextStyle.normalSemiBold16
                            .copyWith(color: lightGrey.withOpacity(0.8)),
                      ),
                    ],
                  );
                }),
          ),
          UIInterface.horizontalDivider(),
          headingText(title: 'Carat'),
          height10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                    child: TextFormFieldWidget(
                  inputBorder: outlineInputBorder,
                  hintText: 'ct',
                  hintStyle:
                      AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
                )),
                width15,
                Expanded(
                    child: TextFormFieldWidget(
                  inputBorder: outlineInputBorder,
                  hintText: 'ct',
                  hintStyle:
                      AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
                )),
              ],
            ),
          ),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Color'),
          height10,
          commonListView(
              itemList: controller.colorList,
              selectedIndex: controller.colorIndex),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Clarity'),
          height10,
          commonListView(
              itemList: controller.clarityList,
              selectedIndex: controller.clarityIndex),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Finish'),
          height10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(
              () => Row(
                children: [
                  InkWell(
                    onTap: () {
                      controller.isGenralPolish.value =
                          !controller.isGenralPolish.value;
                      controller.update();
                    },
                    child: Container(
                      height: 50,
                      width: 120,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: greyAppcolor),
                          color: controller.isGenralPolish.value == false
                              ? appColor
                              : null),
                      child: Center(
                        child: Text(
                          'General',
                          style: AppTextStyle.normalSemiBold16.copyWith(
                              color: controller.isGenralPolish.value == false
                                  ? primaryWhite
                                  : darkGrey),
                        ),
                      ),
                    ),
                  ),
                  width15,
                  InkWell(
                    onTap: () {
                      controller.isGenralPolish.value =
                          !controller.isGenralPolish.value;
                      controller.update();
                    },
                    child: Container(
                      height: 50,
                      width: 120,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: greyAppcolor),
                          color: controller.isGenralPolish.value == true
                              ? appColor
                              : null),
                      child: Center(
                        child: Text(
                          'Specific',
                          style: AppTextStyle.normalSemiBold16.copyWith(
                              color: controller.isGenralPolish.value == true
                                  ? primaryWhite
                                  : darkGrey),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Cut'),
          height10,
          commonListView(
              itemList: controller.cutList, selectedIndex: controller.cutIndex),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'polish'),
          height10,
          commonListView(
              itemList: controller.polishList,
              selectedIndex: controller.polishIndex),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Symmetry'),
          height10,
          commonListView(
              itemList: controller.symmetryList,
              selectedIndex: controller.symmetryIndex),
          height10,
          UIInterface.horizontalDivider(),
          headingText(title: 'Lab'),
          height10,
          commonListView(
              itemList: controller.labList, selectedIndex: controller.labIndex),
          height10,
          UIInterface.horizontalDivider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Price',
              style: AppTextStyle.normalRegular16.copyWith(
                  color: lightGrey.withOpacity(0.8),
                  fontWeight: FontWeight.w600),
            ),
          ),
          height10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                    child: TextFormFieldWidget(
                  inputBorder: outlineInputBorder,
                  controller: controller.priceFormController,
                  prefixIcon: Padding(
                    padding:
                        const EdgeInsets.only(top: 20, bottom: 20, left: 20),
                    child: Text(
                      '\$',
                      style:
                          AppTextStyle.normalBold14.copyWith(color: lightGrey),
                    ),
                  ),
                  contentPadding: const EdgeInsets.only(bottom: 20),
                  keyboardType: TextInputType.phone,
                  hintText: 'From',
                )),
                width10,
                Expanded(
                    child: TextFormFieldWidget(
                  inputBorder: outlineInputBorder,
                  controller: controller.priceToController,
                  prefixIcon: Padding(
                    padding:
                        const EdgeInsets.only(top: 20, bottom: 20, left: 20),
                    child: Text(
                      '\$',
                      style:
                          AppTextStyle.normalBold14.copyWith(color: lightGrey),
                    ),
                  ),
                  contentPadding: const EdgeInsets.only(bottom: 20),
                  hintText: 'To',
                  keyboardType: TextInputType.phone,
                )),
                width10,
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: greyAppcolor)),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Text('\$'),
                        ),
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButtonFormField(
                              focusColor: Colors.transparent,
                              decoration: const InputDecoration(
                                  isDense: true,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  focusColor: Colors.transparent,
                                  filled: true,
                                  hoverColor: Colors.transparent,
                                  fillColor: Colors.transparent),
                              iconSize: 0.0,
                              hint: Text('Total'.toString(),
                                  style: AppTextStyle.normalSemiBold14.copyWith(
                                      color: blackColor,
                                      fontWeight: FontWeight.w400)),
                              isExpanded: true,
                              style: AppTextStyle.normalSemiBold16
                                  .copyWith(color: blackColor),
                              items: controller.totalPriceList.map(
                                (val) {
                                  return DropdownMenuItem<String>(
                                    value: val,
                                    child: Text(val,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.normalSemiBold14
                                            .copyWith(color: grey)),
                                  );
                                },
                              ).toList(),
                              onChanged: (value) {},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          height25,
          Stack(
            children: [
              Container(
                height: 50,
                width: Get.width,
                margin: const EdgeInsets.only(left: 20, right: 20, top: 15),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30), color: appColor),
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                            context: context,
                            constraints:
                                BoxConstraints(maxHeight: Get.height / 1.2),
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: SingleChildScrollView(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        height15,
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Advanced Search',
                                            style: AppTextStyle.normalSemiBold20
                                                .copyWith(fontFamily: 'Butler'),
                                          ),
                                        ),
                                        height10,
                                        UIInterface.horizontalDivider(),
                                        height10,
                                        advanceSearchWidget(
                                            title: 'Ratio',
                                            fromcontroller:
                                                controller.fromRatioController,
                                            tocontroller:
                                                controller.toRatioController),
                                        height15,
                                        advanceSearchWidget(
                                            title: 'Length',
                                            fromcontroller:
                                                controller.fromLengthController,
                                            tocontroller:
                                                controller.toLengthController),
                                        height15,
                                        advanceSearchWidget(
                                            title: 'Width',
                                            fromcontroller:
                                                controller.fromWidthController,
                                            tocontroller:
                                                controller.toWidthController),
                                        height15,
                                        advanceSearchWidget(
                                            title: 'Depth',
                                            fromcontroller:
                                                controller.fromDepthController,
                                            tocontroller:
                                                controller.toDepthController),
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Depth',
                                          fromcontroller:
                                              controller.fromDepthController,
                                          tocontroller: controller
                                              .toDepthpercentageController,
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 15, bottom: 15, left: 10),
                                            child: Text(
                                              '%',
                                              style: AppTextStyle
                                                  .normalSemiBold16
                                                  .copyWith(
                                                color: lightGrey,
                                              ),
                                            ),
                                          ),
                                        ),
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Tabel',
                                          fromcontroller:
                                              controller.fromTabelController,
                                          tocontroller:
                                              controller.totabelController,
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 15, bottom: 15, left: 10),
                                            child: Text(
                                              '%',
                                              style: AppTextStyle
                                                  .normalSemiBold16
                                                  .copyWith(
                                                color: lightGrey,
                                              ),
                                            ),
                                          ),
                                        ),
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Pavilion Angle',
                                          fromcontroller: controller
                                              .fromPavillionController,
                                          tocontroller:
                                              controller.toPavillionController,
                                        ),
                                        height15,
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Crown Angle',
                                          fromcontroller:
                                              controller.fromCrownController,
                                          tocontroller:
                                              controller.toCrownController,
                                        ),
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Pavilion Depth',
                                          fromcontroller: controller
                                              .fromPavillionDepthController,
                                          tocontroller: controller
                                              .toPavillionDepthController,
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 15, bottom: 15, left: 10),
                                            child: Text(
                                              '%',
                                              style: AppTextStyle
                                                  .normalSemiBold16
                                                  .copyWith(
                                                color: lightGrey,
                                              ),
                                            ),
                                          ),
                                        ),
                                        height15,
                                        advanceSearchWidget(
                                          title: 'Crown Height',
                                          fromcontroller: controller
                                              .fromCrownHeightController,
                                          tocontroller: controller
                                              .toCrownHeightController,
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 15, bottom: 15, left: 10),
                                            child: Text(
                                              '%',
                                              style: AppTextStyle
                                                  .normalSemiBold16
                                                  .copyWith(
                                                color: lightGrey,
                                              ),
                                            ),
                                          ),
                                        ),
                                        height10,
                                        headingText(title: 'Fluorescence'),
                                        height10,
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Row(
                                            children: [
                                              customDropdown(
                                                itemList:
                                                    controller.fluorescence,
                                                onChanged: (val) {
                                                  controller.fluorescenceFrom
                                                      ?.value = val.toString();
                                                  setState(() {});
                                                },
                                                hinrText: controller
                                                            .fluorescenceFrom ==
                                                        null
                                                    ? 'From'
                                                    : controller
                                                        .fluorescenceFrom
                                                        .toString(),
                                              ),
                                              width15,
                                              customDropdown(
                                                itemList:
                                                    controller.fluorescence,
                                                onChanged: (val) {
                                                  controller.fluorescenceTo
                                                      ?.value = val.toString();
                                                  setState(() {});
                                                },
                                                hinrText: controller
                                                            .fluorescenceTo ==
                                                        null
                                                    ? 'To'
                                                    : controller.fluorescenceTo
                                                        .toString(),
                                              ),
                                            ],
                                          ),
                                        ),
                                        height10,
                                        headingText(title: 'Girdle'),
                                        height10,
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Row(
                                            children: [
                                              customDropdown(
                                                itemList: controller.gridle,
                                                onChanged: (val) {
                                                  controller.gridleFrom?.value =
                                                      val.toString();
                                                  setState(() {});
                                                },
                                                hinrText:
                                                    controller.gridleFrom ==
                                                            null
                                                        ? 'From'
                                                        : controller.gridleFrom
                                                            .toString(),
                                              ),
                                              width15,
                                              customDropdown(
                                                itemList: controller.gridle,
                                                onChanged: (val) {
                                                  controller.gridleTo?.value =
                                                      val.toString();
                                                  setState(() {});
                                                },
                                                hinrText:
                                                    controller.gridleTo == null
                                                        ? 'To'
                                                        : controller.gridleTo
                                                            .toString(),
                                              ),
                                            ],
                                          ),
                                        ),
                                        height20,
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    Get.back();
                                                  },
                                                  child: Container(
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        border: Border.all(
                                                            color:
                                                                containerColor)),
                                                    child: Center(
                                                      child: Text(
                                                        'Cancel',
                                                        style: AppTextStyle
                                                            .normalBold16
                                                            .copyWith(
                                                                color:
                                                                    containerColor),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              width15,
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    controller
                                                        .filterProductList(
                                                            context);
                                                  },
                                                  child: Container(
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                      color: containerColor,
                                                      border: Border.all(
                                                          color:
                                                              containerColor),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'Done',
                                                        style: AppTextStyle
                                                            .normalBold16
                                                            .copyWith(
                                                                color:
                                                                    whiteColor),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ]),
                                ),
                              );
                            });
                      },
                      child: Text(
                        'Adv Search',
                        style: AppTextStyle.normalSemiBold16
                            .copyWith(color: primaryWhite),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Clear Search',
                      style: AppTextStyle.normalSemiBold16
                          .copyWith(color: primaryWhite),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: () {
                    controller.filterProductList(context);
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        border: Border.all(color: primaryWhite, width: 2),
                        shape: BoxShape.circle,
                        color: containerColor),
                    child: Center(
                      child: Text(
                        'Search',
                        style: AppTextStyle.normalSemiBold16
                            .copyWith(color: primaryWhite),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          height20,
        ],
      ),
    );
  }

  Widget commonListView({
    itemList,
    required List selectedIndex,
  }) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemCount: itemList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                if (selectedIndex.isEmpty) {
                  selectedIndex.add(index);
                } else if (selectedIndex.length == 1) {
                  selectedIndex.insert(1, index);
                } else if (selectedIndex.first > index) {
                  selectedIndex[0] = index;
                } else if (selectedIndex.last < index) {
                  selectedIndex[1] = index;
                } else if (selectedIndex.first == index) {
                  selectedIndex[0] = index + 1;
                } else if (selectedIndex.last == index) {
                  selectedIndex[1] = index - 1;
                }
                setState(() {});
              },
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: selectedIndex.isEmpty
                        ? primaryWhite
                        : (selectedIndex.first <= index &&
                                selectedIndex.last >= index)
                            ? appColor
                            : primaryWhite,
                    border: Border.all(color: greyAppcolor)),
                child: Center(
                    child: Text(
                  itemList[index],
                  style: AppTextStyle.normalSemiBold16.copyWith(
                      color: selectedIndex.isEmpty
                          ? darkGrey
                          : (selectedIndex.first <= index &&
                                  selectedIndex.last >= index)
                              ? whiteColor
                              : darkGrey),
                )),
              ),
            );
          }),
    );
  }

  Widget headingText({required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: AppTextStyle.normalRegular16.copyWith(
            color: lightGrey.withOpacity(0.8), fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget advanceSearchWidget({
    required String title,
    Widget? prefixIcon,
    EdgeInsetsGeometry? contentPadding,
    TextEditingController? fromcontroller,
    TextEditingController? tocontroller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headingText(title: title),
        height10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                  child: TextFormFieldWidget(
                inputBorder: outlineInputBorder,
                hintText: 'From',
                controller: fromcontroller,
                filledColor: primaryWhite,
                prefixIcon: prefixIcon,
                hintStyle:
                    AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
              )),
              width15,
              Expanded(
                  child: TextFormFieldWidget(
                inputBorder: outlineInputBorder,
                hintText: 'To',
                controller: tocontroller,
                filledColor: primaryWhite,
                prefixIcon: prefixIcon,
                hintStyle:
                    AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
              )),
            ],
          ),
        )
      ],
    );
  }

  Widget customDropdown(
      {String? hinrText,
      required List itemList,
      required void Function(String?)? onChanged}) {
    return Expanded(
      child: Container(
        height: 60,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: greyAppcolor)),
        child: Center(
          child: DropdownButtonHideUnderline(
            child: DropdownButtonFormField(
              focusColor: Colors.transparent,
              decoration: const InputDecoration(
                  isDense: true,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  focusColor: Colors.transparent,
                  filled: true,
                  hoverColor: Colors.transparent,
                  fillColor: Colors.transparent),
              iconSize: 0.0,
              hint: Text(hinrText.toString(),
                  style: AppTextStyle.normalSemiBold14.copyWith(
                      color: blackColor, fontWeight: FontWeight.w400)),
              // isExpanded: true,
              style: AppTextStyle.normalSemiBold16.copyWith(color: blackColor),
              items: itemList.map(
                (val) {
                  return DropdownMenuItem<String>(
                    value: val,
                    child: Text(val,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.normalSemiBold14
                            .copyWith(color: grey)),
                  );
                },
              ).toList(),
              onChanged: onChanged,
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
