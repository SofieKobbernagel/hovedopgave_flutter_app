import 'package:flutter/material.dart';
import 'package:hovedopgave_flutter_app/widgets/app_shell.dart';
import 'package:hovedopgave_flutter_app/models/boardmember_model.dart';
import 'package:hovedopgave_flutter_app/services/api_service.dart';
import 'package:hovedopgave_flutter_app/widgets/boardmember_card.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  final ApiService _apiService = ApiService();

  List<BoardMember> boardMembers = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBoardMembers();
  }

  Future<void> _loadBoardMembers() async {
    try {
      final result = await _apiService.getBoardMembers();
      if (!mounted) return;

      setState(() {
        boardMembers = result;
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
              'Foreningen Danmarks Private Skoler – grundskoler og gymnasier ledes af en bestyrelse, der vælges ved foreningens årsmøde i henhold til vedtægterne.',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontSize: 20, fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              )
            else if (errorMessage != null)
              Text('Error: $errorMessage')
            else if (boardMembers.isEmpty)
              const Text('Ingen bestyrelsesmedlemmer fundet.')
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: boardMembers.length,
                itemBuilder: (context, index) {
                  final boardMember = boardMembers[index];
                  return BoardMemberCard(boardMember: boardMember);
                },
              ),
          ],
        ),
      ),
    );
  }
}
