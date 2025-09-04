import 'package:jas_diamond_app/export.dart';

class ShippingAddressWidget extends StatefulWidget {
  final GetUserAddresses userAddresses;
  final AccountScreenController accountController;
  const ShippingAddressWidget({
    Key? key,
    required this.accountController,
    required this.userAddresses,
  }) : super(key: key);

  @override
  State<ShippingAddressWidget> createState() => _ShippingAddressWidgetState();
}

class _ShippingAddressWidgetState extends State<ShippingAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AdvanceSearchWidget(
            title: 'shipping_address_1',
            hintText: 'shipping_address_1',
            controller: widget.accountController.shippingaddress1,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'shipping_address_2',
            hintText: 'shipping_address_2',
            controller: widget.accountController.shippingaddress2,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'shipping_postcode',
            hintText: 'shipping_postcode',
            controller: widget.accountController.shippingpostcode,
            inputBorder: outlineInputBorder,
            keyboardType: TextInputType.phone,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'shipping_city',
            hintText: 'shipping_city',
            controller: widget.accountController.shippingcity,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'shipping_state',
            hintText: 'shipping_state',
            controller: widget.accountController.shippingstate,
            inputBorder: outlineInputBorder,
          ),
          height15,
          AdvanceSearchWidget(
            title: 'shipping_country',
            hintText: 'shipping_country',
            controller: widget.accountController.shippingcountry,
            inputBorder: outlineInputBorder,
          ),
          height15,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: UIInterface.appButton(
              onTap: () async {
                widget.accountController.userAddress.value = GetUserAddresses(
                  billingAddress1:
                      widget.accountController.billingaddress1.text.toString(),
                  billingAddress2:
                      widget.accountController.billingaddress2.text.toString(),
                  billingCity:
                      widget.accountController.billingcity.text.toString(),
                  billingCountry:
                      widget.accountController.billingcountry.text.toString(),
                  billingPostcode:
                      widget.accountController.billingpostcode.text.toString(),
                  billingState:
                      widget.accountController.billingstate.text.toString(),
                  shippingAddress1:
                      widget.accountController.shippingaddress1.text.toString(),
                  shippingAddress2:
                      widget.accountController.shippingaddress2.text.toString(),
                  shippingCity:
                      widget.accountController.shippingcity.text.toString(),
                  shippingCountry:
                      widget.accountController.shippingcountry.text.toString(),
                  shippingPostcode:
                      widget.accountController.shippingpostcode.text.toString(),
                  shippingState:
                      widget.accountController.shippingstate.text.toString(),
                );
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
