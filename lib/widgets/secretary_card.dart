import 'package:flutter/material.dart';
import 'package:hovedopgave_flutter_app/models/secretary_model.dart';
import 'dart:convert';
class SecretaryCard extends StatelessWidget {
  final Secretary secretary;

  //constructor
  const SecretaryCard({
    super.key,
    required this.secretary,
  });
 Widget buildProfileImage() {
    try {
      if (secretary.imageUrl == null || secretary.imageUrl!.isEmpty) {
        return _placeholder();
      }

      final bytes = base64Decode(secretary.imageUrl!);

      return Image.memory(
        bytes,
        width: 100,
        height: 120,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    } catch (_) {
      return _placeholder();
    }
  }

  Widget _placeholder() {
    return Container(
      width: 100,
      height: 120,
      color: Colors.grey[300],
      child: const Icon(Icons.person, size: 50, color: Colors.white),
    );
  }
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final textStyle = textTheme.bodyMedium?.copyWith(
      fontFamily: 'Segoe UI',
      fontWeight: FontWeight.w300,
      fontSize: 16,
      color: const Color(0xFF535353),
    );
    final titleStyle = textTheme.titleLarge?.copyWith(
      fontFamily: 'Segoe UI',
      fontWeight: FontWeight.w500,
      fontSize: 18,
      color: const Color(0xFF535353),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 32.0), // Controls the space between cards
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildProfileImage(),
            const SizedBox(width: 12),

            // 2. Vertical Red Divider
            Container(
              width: 2,
              color: const Color(0xFF9E1B1E),
            ),
            const SizedBox(width: 16),

            // 3. Information Box
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    secretary.name,
                    style: titleStyle,
                  ),
                  Text(
                    secretary.role,
                    style: textStyle,
                  ),
                  const Divider(
                    color: Color(0xFFE5E5E5),
                  ),
                  
                  if (secretary.email != null && secretary.email!.isNotEmpty)
                    Text(
                      secretary.email!,
                      style: textStyle,
                    ),
                  if (secretary.phoneNumber != null && secretary.phoneNumber!.isNotEmpty)
                    Text(
                      secretary.phoneNumber!,
                      style: textStyle,
                    ),
                  if(secretary.responsibilityArea != null && secretary.responsibilityArea!.isNotEmpty)
                    Text(
                      secretary.responsibilityArea!,
                      style: textStyle,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

