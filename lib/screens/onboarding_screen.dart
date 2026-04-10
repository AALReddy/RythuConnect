import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rythu_connect/l10n/app_localizations.dart';
import 'package:rythu_connect/models/user.dart';
import 'package:rythu_connect/providers/app_providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  UserRole? _role;
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.onboardingTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: t.nameLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Text(t.selectRoleLabel),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              children: <Widget>[
                ChoiceChip(
                  label: Text(t.roleFarmer),
                  selected: _role == UserRole.farmer,
                  onSelected: (selected) => setState(() {
                    _role = selected ? UserRole.farmer : null;
                  }),
                ),
                ChoiceChip(
                  label: Text(t.roleBuyer),
                  selected: _role == UserRole.buyer,
                  onSelected: (selected) => setState(() {
                    _role = selected ? UserRole.buyer : null;
                  }),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_role == null || _nameController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(t.fillAllFields)),
                    );
                    return;
                  }
                  ref.read(currentUserProvider.notifier).state = UserProfile(
                    displayName: _nameController.text.trim(),
                    role: _role!,
                  );
                  if (_role == UserRole.farmer) {
                    context.go('/create-listing');
                  } else {
                    context.go('/storage');
                  }
                },
                child: Text(t.continueCta),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

