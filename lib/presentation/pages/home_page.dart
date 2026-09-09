import 'package:flutter/material.dart';

import '../../data/proverb_repository.dart';
import '../../domain/entities/proverb.dart';
import 'proverb_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    this.repository = const ProverbRepository(),
  });

  final ProverbRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('متلونه')),
      body: FutureBuilder<List<Proverb>>(
        future: repository.loadAll(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Proverbs could not be opened.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final proverbs = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: proverbs.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Text(
                  'The proverb, the literal line, and why it is said.',
                  style: Theme.of(context).textTheme.bodyLarge,
                );
              }
              final proverb = proverbs[index - 1];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(proverb.pashto),
                subtitle: Text(proverb.literal),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => ProverbDetailPage(proverb: proverb),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
