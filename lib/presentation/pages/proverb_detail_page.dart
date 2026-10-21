import 'package:flutter/material.dart';

import '../../domain/entities/proverb.dart';

class ProverbDetailPage extends StatefulWidget {
  const ProverbDetailPage({
    super.key,
    required this.proverb,
    required this.favorited,
    required this.onFavoriteChanged,
  });

  final Proverb proverb;
  final bool favorited;
  final ValueChanged<bool> onFavoriteChanged;

  @override
  State<ProverbDetailPage> createState() => _ProverbDetailPageState();
}

class _ProverbDetailPageState extends State<ProverbDetailPage> {
  late bool _favorited = widget.favorited;

  void _toggle() {
    final next = !_favorited;
    setState(() => _favorited = next);
    widget.onFavoriteChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('متل'),
        actions: [
          IconButton(
            tooltip: _favorited ? 'Remove favourite' : 'Save favourite',
            onPressed: _toggle,
            icon: Icon(_favorited ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(widget.proverb.pashto, style: textTheme.headlineSmall),
          const SizedBox(height: 24),
          Text('Literal', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(widget.proverb.literal),
          const SizedBox(height: 24),
          Text('When people say it', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(widget.proverb.context),
        ],
      ),
    );
  }
}
