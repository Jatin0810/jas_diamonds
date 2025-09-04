import 'package:jas_diamond_app/export.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({Key? key}) : super(key: key);

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  final controller = Get.put(HomeScreenController());
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: Get.height / 3.1,
          width: Get.width,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AppAsset.drawerBackground),
                fit: BoxFit.cover),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              dataStorage.read('imageUrl') != null ?  ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: Image.network(dataStorage.read('imageUrl'),
                               height: 150,
                                  width: 150,
                                  fit: BoxFit.cover,
                              ))  :  ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: Image.asset(
                                  AppAsset.person,
                                  height: 150,
                                  width: 150,
                                ),
                              ),
          
             
              height10,
              Text(
                dataStorage.read('display_name').toString(),
                style: AppTextStyle.normalSemiBold20
                    .copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        height15,
        customListView(
            icon: AppAsset.search,
            title: "Search",
            onTap: () {
              Get.off(() => const HomeScreen());
            }),
        customHeight(40),
        customListView(
            icon: AppAsset.info,
            title: "My Inquiry",
            onTap: () {
              Get.off(() => const MyInquiryScreen());
            }),
        customHeight(40),
        customListView(
            icon: AppAsset.like,
            title: "My Whishlist",
            onTap: () {
              Get.off(() => const MyWhishlistScreen());
            }),
        customHeight(40),
        customListView(icon: AppAsset.save, title: "Saved Search"),
        customHeight(40),
        customListView(
            icon: AppAsset.user,
            title: "My Account",
            onTap: () {
              controller.key.currentState!.openEndDrawer();
              Get.off(() => const MyAccountScreen());
            }),
        customHeight(40),
        customListView(
            icon: AppAsset.logout,
            title: "Logout",
            onTap: () {
              controller.logout(context);
            }),
      ],
    );
  }

  Widget customListView(
      {required String icon, required String title, Function()? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Image.asset(
              icon,
              height: 25,
              width: 25,
            ),
            width20,
            Text(
              title,
              style: AppTextStyle.normalSemiBold16.copyWith(color: darkGrey),
            )
          ],
        ),
      ),
    );
  }
}
