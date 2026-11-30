class Secretary {
  String role;
  String name;
  String email;
  String phoneNumber;
  String? responsibilityArea;
  String imageUrl;

  Secretary({
    required this.role,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.responsibilityArea,
    required this.imageUrl,
  });

  factory Secretary.fromJson(Map<String, dynamic> json) => Secretary(
    role: json['role'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    phoneNumber: json['phoneNumber'] as String,
    responsibilityArea: json['responsibilityArea'] as String?,
    imageUrl: json['imageUrl'] as String,
  );
}