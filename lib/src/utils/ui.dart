import 'package:jas_diamond_app/export.dart';

class UIInterface {
  static Widget appButton({
    String? title,
    Decoration? decoration,
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: Get.width,
        decoration:decoration?? BoxDecoration(
            borderRadius: BorderRadius.circular(30), color: appColor),
        child: Center(
          child: Text(
            title!,
            style: AppTextStyle.normalBold20.copyWith(color: whiteColor),
          ),
        ),
      ),
    );
  }

  static Widget horizontalDivider() {
    return const Divider(
      thickness: 1,
      color: dividerGrey,
    );
  }
}
