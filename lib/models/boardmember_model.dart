class BoardMember {
  String role;
  String name;
  String? email;
  String? phoneNumber;
  String? description;
  String? imageUrl;

  BoardMember({
    required this.role,
    required this.name,
    this.email,
    this.phoneNumber,
    this.description,
    this.imageUrl,
  });

  factory BoardMember.fromJson(Map<String, dynamic> json) => BoardMember(
    role: json['role']?['roleName'] as String,
    name: json['name'] as String,
    email: json['email'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    description: json['description'] as String?,
    imageUrl: json['imageUrl'] as String?,
  );
}