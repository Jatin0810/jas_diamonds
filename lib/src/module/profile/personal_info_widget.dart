import 'package:jas_diamond_app/export.dart';

class PersonalInfoWidget extends StatefulWidget {
  final AccountScreenController accountController;
  const PersonalInfoWidget({Key? key, required this.accountController})
      : super(key: key);

  @override
  State<PersonalInfoWidget> createState() => _PersonalInfoWidgetState();
}

class _PersonalInfoWidgetState extends State<PersonalInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AdvanceSearchWidget(
              title: 'First name',
              hintText: 'First name',
              controller: widget.accountController.firstNameController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Last name',
              hintText: 'Last name',
              controller: widget.accountController.lastNameController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Display name',
              hintText: 'Display name',
              controller: widget.accountController.displayNameController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Company name',
              hintText: 'Company name',
              controller: widget.accountController.companyNameController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Email Address',
              hintText: 'Email Address',
              enabled: false,
              controller: widget.accountController.emailController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: ChangePasswordWidget(
                      accountController: widget.accountController,
                    ),
                  ),
                );
              },
              child: AdvanceSearchWidget(
                title: 'Password',
                hintText: 'Password',
                enabled: false,
                controller: widget.accountController.passwordController,
                inputBorder: outlineInputBorder,
                suffixIcon: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                  child: Text(
                    'Change',
                    style: AppTextStyle.normalBold14.copyWith(color: appColor),
                  ),
                ),
              ),
            ),
            height25,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: UIInterface.appButton(
                  onTap: () async {
                    widget.accountController.saveUserAcoountDetails(context);
                  },
                  title: 'Save Change',
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5), color: appColor)),
            )
          ],
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(5.0),
    borderSide: const BorderSide(color: whiteColor),
  );
}
