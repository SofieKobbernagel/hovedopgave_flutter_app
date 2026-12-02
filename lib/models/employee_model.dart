class Employee{
  final int? schoolId;
  String role;
  String name;
  String? email;
  String? phoneNumber;
  int? yearAppointed;
  int? yearEmployed;
  String? other;
  String? imageUrl;

  Employee({
    this.schoolId,
    required this.role,
    required this.name,
    this.email,
    this.phoneNumber,
    this.yearAppointed,
    this.yearEmployed,
    this.other,
    this.imageUrl,
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    schoolId: json['schoolID'] as int?,
    role: json['role']?['roleName'] as String,
    name: json['name'] as String,
    email: json['email'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    yearAppointed: json['yearAppointed'] as int?,
    yearEmployed: json['yearEmployed'] as int?,
    other: json['description'] as String?,
    imageUrl: json['imageUrl'] as String?,
  );
}