import '../../../export.dart';

class AddressesWidget extends StatefulWidget {
  final GetUserAccountDetails userAccountDetails;
  final GetUserAddresses userAddresses;
  final AccountScreenController accountController;
  const AddressesWidget(
      {Key? key,
      required this.userAccountDetails,
      required this.userAddresses,
      required this.accountController})
      : super(key: key);

  @override
  State<AddressesWidget> createState() => _AddressesWidgetState();
}

class _AddressesWidgetState extends State<AddressesWidget> {
  final controller = Get.put(AccountScreenController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          height25,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Billing Address',
                style: AppTextStyle.normalSemiBold18
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              InkWell(
                  onTap: () {
                    showBottomSheet(
                      context: context,
                      builder: (context) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: BillingAddressWidget(
                          userAddresses: widget.userAddresses,
                          accountController: widget.accountController,
                        ),
                      ),
                    );
                  },
                  child: const Icon(Icons.edit))
            ],
          ),
          height25,
          Container(
            width: Get.width,
            color: primaryWhite,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                Obx(
                  () => Text(
                    (controller.userAddress.value.billingAddress1 != null &&
                            controller.userAddress.value.billingAddress1 !=
                                'null' &&
                            controller.userAddress.value.billingAddress1 != '')
                        ? '${controller.userAddress.value.billingAddress1} ${controller.userAddress.value.billingCity} ${controller.userAddress.value.billingCountry}'
                        : "No Address Found",
                    style: AppTextStyle.normalSemiBold18
                        .copyWith(color: lightGrey, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          height20,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shipping Address',
                style: AppTextStyle.normalSemiBold18
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              InkWell(
                  onTap: () {
                    showBottomSheet(
                      context: context,
                      builder: (context) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: ShippingAddressWidget(
                          userAddresses: widget.userAddresses,
                          accountController: widget.accountController,
                        ),
                      ),
                    );
                  },
                  child: const Icon(Icons.edit))
            ],
          ),
          height25,
          Container(
            width: Get.width,
            color: primaryWhite,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                Obx(
                  () => Text(
                    (controller.userAddress.value.shippingAddress1 != null &&
                            controller.userAddress.value.shippingAddress1 !=
                                'null' &&
                            controller.userAddress.value.shippingAddress1 != '')
                        ? '${controller.userAddress.value.shippingAddress1} ${controller.userAddress.value.shippingAddress2} ${controller.userAddress.value.shippingCity} ${controller.userAddress.value.shippingCountry}'
                        : "No Address Found",
                    style: AppTextStyle.normalSemiBold18
                        .copyWith(color: lightGrey, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
          height25,
        ]),
      ),
    );
  }
}
