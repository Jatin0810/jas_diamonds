import '../../export.dart';

class GetUserAddresses {
  String? message;
  String? firstName;
  String? lastName;
  String? billingAddress1;
  String? billingAddress2;
  String? billingCountry;
  String? billingState;
  String? billingCity;
  String? billingPostcode;
  String? shippingFirstName;
  String? shippingLastName;
  String? shippingAddress1;
  String? shippingAddress2;
  String? shippingCity;
  String? shippingPostcode;
  String? shippingCountry;
  String? shippingState;

  GetUserAddresses(
      {this.message,
      this.firstName,
      this.lastName,
      this.billingAddress1,
      this.billingAddress2,
      this.billingCountry,
      this.billingState,
      this.billingCity,
      this.billingPostcode,
      this.shippingFirstName,
      this.shippingLastName,
      this.shippingAddress1,
      this.shippingAddress2,
      this.shippingCity,
      this.shippingPostcode,
      this.shippingCountry,
      this.shippingState});

  GetUserAddresses.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    billingAddress1 = json['billing_address_1'];
    billingAddress2 = json['billing_address_2'];
    billingCountry = json['billing_country'];
    billingState = json['billing_state'];
    billingCity = json['billing_city'];
    billingPostcode = json['billing_postcode'];
    shippingFirstName = json['shipping_first_name'];
    shippingLastName = json['shipping_last_name'];
    shippingAddress1 = json['shipping_address_1'];
    shippingAddress2 = json['shipping_address_2'];
    shippingCity = json['shipping_city'];
    shippingPostcode = json['shipping_postcode'];
    shippingCountry = json['shipping_country'];
    shippingState = json['shipping_state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, String> data = <String, String>{};
    data['userId'] = dataStorage.read('ID');
    data['message'] = message.toString();
    data['first_name'] = firstName.toString();
    data['last_name'] = lastName.toString();
    data['billing_address_1'] = billingAddress1.toString();
    data['billing_address_2'] = billingAddress2.toString();
    data['billing_country'] = billingCountry.toString();
    data['billing_state'] = billingState.toString();
    data['billing_city'] = billingCity.toString();
    data['billing_postcode'] = billingPostcode.toString();
    data['shipping_first_name'] = shippingFirstName.toString();
    data['shipping_last_name'] = shippingLastName.toString();
    data['shipping_address_1'] = shippingAddress1.toString();
    data['shipping_address_2'] = shippingAddress2.toString();
    data['shipping_city'] = shippingCity.toString();
    data['shipping_postcode'] = shippingPostcode.toString();
    data['shipping_country'] = shippingCountry.toString();
    data['shipping_state'] = shippingState.toString();
    return data;
  }
}
