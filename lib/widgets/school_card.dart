import 'package:flutter/material.dart';
import 'package:hovedopgave_flutter_app/models/school_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SchoolCard extends StatelessWidget {
  final School school;
  final VoidCallback onTap;
  final Widget? trailing;

  //constructor
  const SchoolCard({
    super.key,
    //when creating a SchoolCard, you must provide a School object
    required this.school,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cardTextStyle = textTheme.bodyMedium?.copyWith(
      color: const Color(0xFF535353),
    );
    final titleStyle = textTheme.titleLarge?.copyWith(
      fontFamily: 'PF Handbook Pro',
      fontWeight: FontWeight.w500,
      decoration: TextDecoration.underline,
      fontSize: 20,
      color: const Color(0xFF535353),
    );

    //Remove whitespace from the website URL
    String? website = school.website?.trim();
    Uri? websiteUrl;
    // Only create a URI if a website exists, and add https:// if needed
    if (website != null && website.isNotEmpty) {
      websiteUrl = Uri.parse(
        website.startsWith(RegExp(r'^https?://', caseSensitive: false))
            ? website
            : 'https://$website',
      );
    }

    return Card(
      //adds space around the card
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: InkWell(
        onTap: onTap, //calls the onTap function when the card is tapped
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(school.name!, style: titleStyle)),
                  const Icon(Icons.chevron_right, color: Color.fromRGBO(188, 49, 43, 1)),
                  ?trailing,
                ],
              ),
              const Divider(
                color: Color.fromRGBO(188, 49, 43, 1),
                //evt. thickness
              ),
              Text(school.address!, style: cardTextStyle),
              const SizedBox(
                height: 8,
              ), //adds space between the address and the zip code/city

              Text('${school.zipCode} ${school.city}', style: cardTextStyle),
              const SizedBox(height: 8),

              //link to the school's website, opens in a new tab
              InkWell(
                onTap: websiteUrl != null
                    ? () async {
                        await launchUrl(websiteUrl!);
                      }
                    : null,
                child: Text(
                  school.website ?? '',
                  style: const TextStyle(color: Color(0xFFC00000)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
