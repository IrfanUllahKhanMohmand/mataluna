import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/entities/proverb.dart';

class ProverbRepository {
  const ProverbRepository();

  Future<List<Proverb>> loadAll() async {
    final raw = await rootBundle.loadString('assets/data/proverbs.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Proverb.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
