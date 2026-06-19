class UserModel {
  final String name;
  final String phone;
  final String email;
  final String pan;
  final String aadhaar;
  final String dob;
  final String address;
  final int creditScore;

  UserModel({
    this.name = 'Abhishek Nair',
    this.phone = '+91 98765 43210',
    this.email = 'abhishek@example.com',
    this.pan = 'ABCDE1234F',
    this.aadhaar = 'XXXX XXXX 4321',
    this.dob = '15 Jan 1995',
    this.address = '42, MG Road, Bengaluru, Karnataka - 560001',
    this.creditScore = 758,
  });

  UserModel copyWith({
    String? name,
    String? phone,
    String? email,
    String? pan,
    String? aadhaar,
    String? dob,
    String? address,
    int? creditScore,
  }) {
    return UserModel(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      pan: pan ?? this.pan,
      aadhaar: aadhaar ?? this.aadhaar,
      dob: dob ?? this.dob,
      address: address ?? this.address,
      creditScore: creditScore ?? this.creditScore,
    );
  }
}
