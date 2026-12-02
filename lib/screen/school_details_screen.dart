import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hovedopgave_flutter_app/widgets/app_shell.dart';
import 'package:hovedopgave_flutter_app/models/school_model.dart';
import 'package:hovedopgave_flutter_app/models/employee_model.dart';
import 'package:hovedopgave_flutter_app/widgets/employee_card.dart';
import 'package:hovedopgave_flutter_app/services/api_service.dart';
import 'package:hovedopgave_flutter_app/widgets/placeholder_image.dart';
import 'package:url_launcher/url_launcher.dart';

class SchoolDetailsScreen extends StatefulWidget {
  final School school;
  const SchoolDetailsScreen({super.key, required this.school});
  
  @override
  State<SchoolDetailsScreen> createState() => _SchoolDetailsScreenState();
}

class _SchoolDetailsScreenState extends State<SchoolDetailsScreen> {
  final ApiService _apiService = ApiService();

  List<Employee> employeeMembers = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadEmployees();
  }
  
  Future<void> _loadEmployees() async {
    try {
      final result = await _apiService.getEmployees();
      if (!mounted) return;

      setState(() {
        employeeMembers = result.where((e) => e.schoolId == widget.school.schoolId).toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
      debugPrint('API Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final school = widget.school;
    final website = school.website?.trim();
    //check if the website starts with "http://" or "https://",
    //if not, add "https://" to the beginning of the website so link works
    final Uri? websiteUrl = website == null || website.isEmpty
      ? null
      : Uri.parse(
      website.startsWith(RegExp(r'^https?://', caseSensitive: false))
          ? website
          : 'https://$website',
    );

    Widget buildProfileImage() {
    try {
      if (school.imageUrl == null || school.imageUrl!.isEmpty) {
        return placeholder(200, 200);
      }

      final bytes = base64Decode(school.imageUrl!);

      return Image.memory(
        bytes,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => placeholder(200, 200),
      );
    } catch (_) {
      return placeholder(200, 200 );
    }
  }

    return AppShell(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(school.name != null)
              Text(
                school.name!,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF535353),
                    ),
              ),
            
            buildProfileImage(),
            const SizedBox(height: 16),

            if(school.address != null && school.zipCode != null && school.city != null && school.phoneNumber != null && school.yearFounded != null && school.website != null && school.email != null)
            Text(school.address!),
            Text('${school.zipCode} ${school.city}'),
            Text('Tlf. ${school.phoneNumber}'),
            Text('Grundlagt ${school.yearFounded}'),
            InkWell(
              onTap: () async {
                if (websiteUrl != null) {
                  await launchUrl(websiteUrl);
                }
              },
              child: Text(
                school.website ?? '',
                style: const TextStyle(color: Color(0xFFC00000)),
              ),
            ),
            if(school.email != null && school.email!.isNotEmpty)
              Text(school.email!),
            const SizedBox(height: 16),
            
            Text('Klassetrin: ${school.levelStart} - ${school.levelEnd} klasse'),
            Text('Antal klassetrin: ${school.numberOfClasses}'),
            Text('Klassekvotient: ${school.classQuota}'),
            Text('Antal elever: ${school.numberOfStudents}'),
            if (school.numberOfStudentsInSFO != null)
              Text('Antal elever i SFO: ${school.numberOfStudentsInSFO}'),
            

            if (school.titleText != null) ...[
              const SizedBox(height: 16),
              Text(
                school.titleText!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                    ),
              ),
            ],
            if (school.descriptionText != null) ...[
              const SizedBox(height: 4),
              Text(school.descriptionText!),
              const SizedBox(height: 8),
            ],

            const Divider(
              color: Color.fromRGBO(188, 49, 43, 1),
            ),

            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: employeeMembers.length,
              itemBuilder: (context, index) {
                final employeeMember = employeeMembers[index];
                return EmployeeCard(employee: employeeMember);
              },
            ),
          ],
        ),
      ),
    );
  }
}
