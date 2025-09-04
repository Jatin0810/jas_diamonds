import 'dart:io';
import 'package:jas_diamond_app/export.dart';

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({Key? key}) : super(key: key);

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {
  final controller = Get.put(AccountScreenController());
  final homeController = Get.put(HomeScreenController());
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
        body: Stack(
          children: [
            Container(
              height: Get.height / 2,
              width: Get.width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppAsset.drawerBackground),
                    fit: BoxFit.cover),
              ),
            ),
            Obx(
              // ignore: unnecessary_null_comparison
              () => (controller.accountDetails.value != null &&
                      // ignore: unnecessary_null_comparison
                      controller.userAddress.value != null)
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppBar(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          title: Text(
                            'My Account',
                            style: AppTextStyle.normalBold24.copyWith(
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Butler'),
                          ),
                          centerTitle: true,
                          leading: Padding(
                            padding: const EdgeInsets.all(15),
                            child: InkWell(
                              onTap: () =>
                                  homeController.key.currentState?.openDrawer(),
                              child: Image.asset(
                                AppAsset.menu,
                                height: 20,
                                width: 20,
                              ),
                            ),
                          ),
                        ),
                        Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            controller.imageFile == null
                                ? dataStorage.read('imageUrl') != null
                                    ? ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        child: Image.network(
                                          dataStorage.read('imageUrl'),
                                          height: 150,
                                          width: 150,
                                          fit: BoxFit.cover,
                                        ))
                                    : ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        child: Image.asset(
                                          AppAsset.person,
                                          height: 150,
                                          width: 150,
                                        ),
                                      )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: Image.file(
                                      File(
                                        controller.imageFile!.path,
                                      ),
                                      height: 150,
                                      width: 150,
                                      fit: BoxFit.cover,
                                    )),
                            Positioned(
                              bottom: -5,
                              right: -5,
                              child: InkWell(
                                onTap: () {
                                  showModalBottomSheet<void>(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return Container(
                                        height: 260.0,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 10),
                                        child: Column(
                                          children: [
                                            const Text('Choose Photo',
                                                style:
                                                    AppTextStyle.normalBold20),
                                            height20,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Column(
                                                  children: [
                                                    InkWell(
                                                      onTap: () async {
                                                        Navigator.pop(context);

                                                        // Pick an image
                                                        controller.imageFile =
                                                            await controller
                                                                .picker
                                                                .pickImage(
                                                                    source: ImageSource
                                                                        .camera);

                                                        if (controller
                                                                .imageFile !=
                                                            null) {
                                                          controller
                                                              .uploadProfileImage();
                                                        }
                                                        setState(() {});
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                                border:
                                                                    Border.all(
                                                                  color: const Color(
                                                                      0xff4D4D4D),
                                                                ),
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: const Icon(
                                                          Icons.camera,
                                                          size: 40,
                                                          color: appColor,
                                                        ),
                                                      ),
                                                    ),
                                                    height10,
                                                    const Text('Camera',
                                                        style: AppTextStyle
                                                            .normalSemiBold16)
                                                  ],
                                                ),
                                                width20,
                                                Column(
                                                  children: [
                                                    InkWell(
                                                      onTap: () async {
                                                        Navigator.pop(context);

                                                        controller.imageFile =
                                                            await controller
                                                                .picker
                                                                .pickImage(
                                                                    source: ImageSource
                                                                        .gallery);
                                                        if (controller
                                                                .imageFile !=
                                                            null) {
                                                          controller
                                                              .uploadProfileImage();
                                                        }
                                                        setState(() {});
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(12),
                                                        decoration:
                                                            BoxDecoration(
                                                                border:
                                                                    Border.all(
                                                                  color: const Color(
                                                                      0xff4D4D4D),
                                                                ),
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: const Icon(
                                                          Icons.photo_library,
                                                          size: 30,
                                                          color: appColor,
                                                        ),
                                                      ),
                                                    ),
                                                    height15,
                                                    const Text('Gallery',
                                                        style: AppTextStyle
                                                            .normalSemiBold16)
                                                  ],
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: primaryWhite,
                                    boxShadow: [
                                      BoxShadow(
                                        offset: const Offset(0, 0),
                                        blurRadius: 2,
                                        spreadRadius: 2,
                                        color: blackColor.withOpacity(0.1),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.only(
                                      left: 8, top: 4, right: 4, bottom: 4),
                                  child: Image.asset(AppAsset.editUser),
                                ),
                              ),
                            )
                          ],
                        ),
                        height25,
                        Text(
                          dataStorage.read('display_name'),
                          style: AppTextStyle.normalBold20
                              .copyWith(color: darkGrey),
                        ),
                        height20,
                        UIInterface.horizontalDivider(),
                        TabBar(
                          controller: controller.tabController,
                          indicatorPadding: const EdgeInsets.only(
                              top: 48, left: 20, right: 20),
                          padding: EdgeInsets.zero,
                          labelPadding:
                              const EdgeInsets.only(left: 0.0, right: 0.0),
                          indicator: const ShapeDecoration(
                            shape: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: appColor,
                                    width: 3,
                                    style: BorderStyle.solid)),
                          ),
                          labelColor: appColor,
                          labelStyle: AppTextStyle.normalBold18
                              .copyWith(fontWeight: FontWeight.w400),
                          unselectedLabelColor: greyText,
                          tabs: const [
                            Tab(
                              text: 'Addresses',
                            ),
                            Tab(
                              text: 'Personal Info',
                            ),
                            Tab(
                              text: 'Company Info',
                            ),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            controller: controller.tabController,
                            children: [
                              Obx(
                                () => AddressesWidget(
                                  userAccountDetails:
                                      controller.accountDetails.value,
                                  userAddresses: controller.userAddress.value,
                                  accountController: controller,
                                ),
                              ),
                              PersonalInfoWidget(
                                accountController: controller,
                              ),
                              CompanyInfoWidget(
                                accountController: controller,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
