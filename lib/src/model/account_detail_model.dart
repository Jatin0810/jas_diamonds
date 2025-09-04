class GetUserAccountDetails {
  int? status;
  String? message;
  String? firstName;
  String? lastName;
  String? email;
  dynamic photo;
  String? billingAddress1;
  String? billingCountry;
  String? billingCity;
  String? billingPostcode;
  String? billingPhone;
  String? priceDisplay;
  String? displayName;
  String? billingCompany;

  GetUserAccountDetails(
      {this.status,
      this.message,
      this.firstName,
      this.lastName,
      this.email,
      this.photo,
      this.billingAddress1,
      this.billingCountry,
      this.billingCity,
      this.billingPostcode,
      this.billingPhone,
      this.priceDisplay,
      this.displayName,
      this.billingCompany});

  GetUserAccountDetails.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    photo = json['photo'];
    billingAddress1 = json['billing_address_1'];
    billingCountry = json['billing_country'];
    billingCity = json['billing_city'];
    billingPostcode = json['billing_postcode'];
    billingPhone = json['billing_phone'];
    priceDisplay = json['price_display'];
    displayName = json['display_name'];
    billingCompany = json['billing_company'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['photo'] = photo;
    data['billing_address_1'] = billingAddress1;
    data['billing_country'] = billingCountry;
    data['billing_city'] = billingCity;
    data['billing_postcode'] = billingPostcode;
    data['billing_phone'] = billingPhone;
    data['price_display'] = priceDisplay;
    data['display_name'] = displayName;
    data['billing_company'] = billingCompany;
    return data;
  }
}