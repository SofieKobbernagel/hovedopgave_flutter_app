class BoardMember {
  String role;
  String name;
  String email;
  String phoneNumber;
  String? description;
  String imageUrl;

  BoardMember({
    required this.role,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.description,
    required this.imageUrl,
  });

  factory BoardMember.fromJson(Map<String, dynamic> json) => BoardMember(
    role: json['role'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phoneNumber: json['phoneNumber'] ?? '',
    description: json['description'],
    imageUrl: json['imageUrl'] ?? '',
  );
}