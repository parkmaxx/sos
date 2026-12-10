import 'package:flutter/material.dart';

import 'data/mock_help_repository.dart';
import 'screens/help_list_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(SosApp(repository: MockHelpRepository()));
}

class SosApp extends StatelessWidget {
  const SosApp({super.key, required this.repository});

  final MockHelpRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOS',
      debugShowCheckedModeBanner: false,
      theme: SosTheme.light(),
      home: HelpListScreen(repository: repository),
    );
  }
}
