class Address {
  final String id;
  final String fullName;
  final String phone;
  final String email;

  final String line1;
  final String line2;
  final String city;
  final String state;
  final String pincode;
  bool isDefault;

  Address({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.line1,
    this.line2 = "",
    required this.city,
    required this.state,
    required this.pincode,
    this.isDefault = false,
  });

  Address copyWith({
    String? fullName,
    String? phone,
    String? email,
    String? line1,
    String? line2,
    String? city,
    String? state,
    String? pincode,
    bool? isDefault,
  }) {
    return Address(
      id: id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      line1: line1 ?? this.line1,
      line2: line2 ?? this.line2,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
