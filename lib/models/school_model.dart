class School{
// final means the value can only be assigned once when the object is created.
// The value cannot be changed through this School object, but a new School
// object with updated values can be loaded from the database.
  final String name;
  final String address;
  final int zipCode;
  final String city;
  final String region;
  final String phoneNumber;
  final int yearFounded;
  final String website;
  final String email;
  final int numberOfClasses;
  final String levelStart;
  final String levelEnd;
  final String classQuota;
  final int numberOfStudents;
  final int? numberOfStudentsInSFO;
  final String? titleText;
  final String? descriptionText;
  final String? imageUrl;
  final bool isGrundskole;
  final bool isGymnasial;
  final double latitude;
  final double longitude;
  



  School({
    required this.name, 
    required this.address, 
    required this.zipCode, 
    required this.city,
    required this.region,
    required this.phoneNumber,
    required this.yearFounded,
    required this.website,
    required this.email,
    required this.numberOfClasses,
    required this.levelStart,
    required this.levelEnd,
    required this.classQuota,
    required this.numberOfStudents,
    this.numberOfStudentsInSFO,
    this.titleText,
    this.descriptionText,
    this.imageUrl,
    required this.latitude,
    required this.longitude,
  }) : isGrundskole = levelEnd != '3.G',
       isGymnasial = levelStart == '1.G' || levelEnd == '3.G';




  factory School.fromJson(Map<String, dynamic> json) => School(
    name: json['navn']['schoolName']as String,
    address: json['address'] as String,
    zipCode: json['zipCode'] as int,
    city: json['city']['schoolCity'] as String,
    region: json['region'] as String,
    phoneNumber: json['telefon']['phoneNumber'] as String,
    yearFounded: json['yearFounded'] as int,
    website: json['hjemmesideLink']['link'] as String,
    email: json['email']['emailAddress'] as String,
    numberOfClasses: json['numberOfClasses'] as int,
    levelStart: json['gradeStart'] as String,
    levelEnd: json['gradeEnd'] as String,
    classQuota: json['classQuotient'] as String,
    numberOfStudents: json['numberOfStudents'] as int,
    numberOfStudentsInSFO: json['numberOfStudentsInSFO'] as int?,
    titleText: json['titleText'] as String?,
    descriptionText: json['descriptionText'] as String?,
    imageUrl: json['image']?['imageUrl'] as String?,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );
}
