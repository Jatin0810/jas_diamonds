import 'package:jas_diamond_app/export.dart';

class CompanyInfoWidget extends StatefulWidget {
  final AccountScreenController accountController;
  const CompanyInfoWidget({Key? key, required this.accountController})
      : super(key: key);

  @override
  State<CompanyInfoWidget> createState() => _CompanyInfoWidgetState();
}

class _CompanyInfoWidgetState extends State<CompanyInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AdvanceSearchWidget(
              title: 'JBT Number',
              hintText: 'JBT Number',
              controller: widget.accountController.jbrController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Tax ID',
              hintText: 'Tax ID',
              controller: widget.accountController.taxIdController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Years In Business',
              hintText: 'Years In Business',
              controller: widget.accountController.yearController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Comments',
              hintText: 'Comments',
              controller: widget.accountController.commentsController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Reference -1',
                style: AppTextStyle.normalBold16.copyWith(color: appColor),
              ),
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Company Name',
              hintText: 'Company Name',
              controller: widget.accountController.companyNameController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Contact Person',
              hintText: 'Contact Person',
              controller: widget.accountController.contactPersonController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Email',
              hintText: 'Email',
              controller: widget.accountController.emailController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: 'Phone',
              hintText: 'Phone',
              controller: widget.accountController.phoneController,
              inputBorder: outlineInputBorder,
            ),
            height15,
            AdvanceSearchWidget(
              title: '% Markup ?',
              hintText: '',
              controller: widget.accountController.markupController,
              inputBorder: outlineInputBorder,
            ),
            height20,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: UIInterface.appButton(
                  onTap: () async {
                    widget.accountController.userCompanyInfo.value =
                        UserCompanyInfoModel(
                      userJBTNumber:
                          widget.accountController.jbrController.text,
                      userTaxId: widget.accountController.taxIdController.text,
                      yearsInBusiness:
                          widget.accountController.yearController.text,
                      comment: widget.accountController.commentsController.text,
                      refCompanyName1:
                          widget.accountController.companyNameController.text,
                      refContactName1:
                          widget.accountController.contactPersonController.text,
                      refEmail1: widget.accountController.emailController.text,
                      refPhone1: widget.accountController.phoneController.text,
                      markup: widget.accountController.markupController.text,
                    );
                    await widget.accountController.saveUserCompanyDetails();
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
