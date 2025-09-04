import '../../../export.dart';

class BillingAddressWidget extends StatefulWidget {
  final GetUserAddresses userAddresses;
  final AccountScreenController accountController;
  const BillingAddressWidget({
    Key? key,
    required this.userAddresses,
    required this.accountController,
  }) : super(key: key);

  @override
  State<BillingAddressWidget> createState() => _BillingAddressWidgetState();
}

class _BillingAddressWidgetState extends State<BillingAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AdvanceSearchWidget(
            title: 'billing_address_1',
            hintText: 'billing_address_1',
            controller: widget.accountController.billingaddress1,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'billing_address_2',
            hintText: 'billing_address_2',
            controller: widget.accountController.billingaddress2,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'billing_postcode',
            hintText: 'billing_postcode',
            controller: widget.accountController.billingpostcode,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'billing_city',
            hintText: 'billing_city',
            controller: widget.accountController.billingcity,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'billing_state',
            hintText: 'billing_state',
            controller: widget.accountController.billingstate,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'billing_country',
            hintText: 'billing_country',
            controller: widget.accountController.billingcountry,
            inputBorder: outlineInputBorder,
          ),
          height15,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: UIInterface.appButton(
              onTap: () async {
                widget.accountController.userAddress.value =
                    GetUserAddresses(
                        billingAddress1: widget
                            .accountController.billingaddress1.text
                            .toString(),
                        billingAddress2: widget
                            .accountController.billingaddress2.text
                            .toString(),
                        billingCity: widget.accountController.billingcity.text
                            .toString(),
                        billingCountry: widget
                            .accountController.billingcountry.text
                            .toString(),
                        billingPostcode: widget.accountController.billingpostcode
                            .text
                            .toString(),
                        billingState: widget.accountController.billingstate.text
                            .toString(),
                        shippingAddress1: widget
                            .accountController.shippingaddress1.text
                            .toString(),
                        shippingAddress2: widget
                            .accountController.shippingaddress2.text
                            .toString(),
                        shippingCity: widget.accountController.shippingcity.text
                            .toString(),
                        shippingPostcode: widget
                            .accountController.shippingpostcode.text
                            .toString(),
                        shippingState: widget
                            .accountController.shippingstate.text
                            .toString(),
                        shippingCountry: widget
                            .accountController.shippingcountry.text
                            .toString());
                await widget.accountController.addUserAddress(context);
                Get.back();
              },
              title: 'SAVE',
              decoration: BoxDecoration(
                color: appColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          height15,
        ],
      ),
    );
  }

  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(5.0),
    borderSide: const BorderSide(color: whiteColor),
  );
}
