import 'package:jas_diamond_app/export.dart';

class ChangePasswordWidget extends StatefulWidget {
  final AccountScreenController accountController;
  const ChangePasswordWidget({
    Key? key,
    required this.accountController,
  }) : super(key: key);

  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Change Password',
              style: AppTextStyle.normalBold16,
            ),
          ),
          height15,
          AdvanceSearchWidget(
              title: 'Old Password',
              hintText: 'Old Password',
              inputBorder: outlineInputBorder,
              controller: widget.accountController.oldPaswordController),
          height15,
          AdvanceSearchWidget(
            title: 'New Password',
            hintText: 'New Password',
            inputBorder: outlineInputBorder,
            controller: widget.accountController.newPasswordController,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'Confirm Password',
            hintText: 'Confirm Password',
            inputBorder: outlineInputBorder,
            controller: widget.accountController.confirmPasswordController,
          ),
          height15,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: UIInterface.appButton(
              onTap: () async {
                widget.accountController.changePasswod();
              },
              title: 'SAVE',
              decoration: BoxDecoration(
                color: appColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(5.0),
    borderSide: const BorderSide(color: greyAppcolor),
  );
}
