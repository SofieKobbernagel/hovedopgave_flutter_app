class Secretary {
  String role;
  String name;
  String? email;
  String? phoneNumber;
  String? responsibilityArea;
  String? imageUrl;

  Secretary({
    required this.role,
    required this.name,
    this.email,
    this.phoneNumber,
    this.responsibilityArea,
    this.imageUrl,
  });

  factory Secretary.fromJson(Map<String, dynamic> json) => Secretary(
    role: json['role']['roleName'] as String,
    name: json['name'] as String,
    email: json['email'] as String?,
    phoneNumber: json['phone'] as String?,
    responsibilityArea: json['description'] as String?,
    imageUrl: json['profilePic'] as String?,
  );
}