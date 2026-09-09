import 'package:flutter/material.dart';

import '../../domain/entities/proverb.dart';

class ProverbDetailPage extends StatelessWidget {
  const ProverbDetailPage({super.key, required this.proverb});

  final Proverb proverb;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('متل')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(proverb.pashto, style: textTheme.headlineSmall),
          const SizedBox(height: 24),
          Text('Literal', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(proverb.literal),
          const SizedBox(height: 24),
          Text('When people say it', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(proverb.context),
        ],
      ),
    );
  }
}
