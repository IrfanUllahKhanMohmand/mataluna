import 'package:flutter/material.dart';

import '../../data/proverb_repository.dart';
import '../../domain/entities/proverb.dart';
import 'proverb_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.repository = const ProverbRepository(),
  });

  final ProverbRepository repository;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Future<List<Proverb>> _load = widget.repository.loadAll();
  String _query = '';

  List<Proverb> _filter(List<Proverb> all) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) {
      return all;
    }
    return all.where((proverb) {
      return proverb.pashto.toLowerCase().contains(q) ||
          proverb.literal.toLowerCase().contains(q) ||
          proverb.context.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('متلونه')),
      body: FutureBuilder<List<Proverb>>(
        future: _load,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Proverbs could not be opened.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final proverbs = _filter(snapshot.data!);
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'The proverb, the literal line, and why it is said.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Search',
                  hintText: 'Pashto, English, or meaning',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 16),
              if (proverbs.isEmpty)
                const Text('No proverbs match that search.')
              else
                for (final proverb in proverbs)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(proverb.pashto),
                    subtitle: Text(proverb.literal),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) =>
                              ProverbDetailPage(proverb: proverb),
                        ),
                      );
                    },
                  ),
            ],
          );
        },
      ),
    );
  }
}
