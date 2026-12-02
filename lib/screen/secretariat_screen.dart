import 'package:flutter/material.dart';
import 'package:hovedopgave_flutter_app/widgets/app_shell.dart';
import 'package:hovedopgave_flutter_app/models/secretary_model.dart';
import 'package:hovedopgave_flutter_app/widgets/secretary_card.dart';
import 'package:hovedopgave_flutter_app/services/api_service.dart';

class SecretariatScreen extends StatefulWidget {
  const SecretariatScreen({super.key});

  @override
  State<SecretariatScreen> createState() => _SecretariatScreenState();
}
class _SecretariatScreenState extends State<SecretariatScreen> {
  final ApiService _apiService = ApiService();

  List<Secretary> secretariatMembers = [];
  bool isLoading = true;
  String? errorMessage;
  @override
  void initState() {
    super.initState();
    _loadSecretariatMembers();
  }

  Future<void> _loadSecretariatMembers() async {
    try {
      final result = await _apiService.getSecretariat();
      if (!mounted) return;

      setState(() {
        secretariatMembers = result;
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
    return AppShell(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Danmarks Private Skolers sekretariat ligger i København. Sekretariatets medarbejdere har faglig ekspertise inden for skolerådgivning, kommunikation, interessevaretagelse og kursusvirksomhed.',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontSize: 20, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: secretariatMembers.length,
              itemBuilder: (context, index) {
                final secretariatMember = secretariatMembers[index];
                return SecretaryCard(secretary: secretariatMember);
              },
            ),
          ],
        ),
      ),
    );
  }
}