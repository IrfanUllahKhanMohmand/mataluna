import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mataluna/data/proverb_repository.dart';
import 'package:mataluna/domain/entities/proverb.dart';
import 'package:mataluna/presentation/pages/home_page.dart';
import 'package:mataluna/presentation/pages/proverb_detail_page.dart';

class _SeedRepository implements ProverbRepository {
  @override
  Future<List<Proverb>> loadAll() async {
    return const [
      Proverb(
        id: 'two-melons',
        pashto: 'په یوه لاس کې دوه هندواڼې نه کېږي',
        literal: 'You cannot hold two watermelons in one hand.',
        context: 'Do not take on two large tasks at once.',
      ),
      Proverb(
        id: 'guest-salt',
        pashto: 'د مېلمه مالګه نه شمېرل کېږي',
        literal: "A guest's salt is not counted.",
        context: 'Hospitality is not a ledger.',
      ),
    ];
  }
}

void main() {
  test('parses a proverb', () {
    final proverb = Proverb.fromJson({
      'id': 'two-melons',
      'pashto': 'په یوه لاس کې دوه هندواڼې نه کېږي',
      'literal': 'You cannot hold two watermelons in one hand.',
      'context': 'Do not take on two large tasks at once.',
    });
    expect(proverb.id, 'two-melons');
  });

  testWidgets('lists proverbs and opens detail', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    expect(find.text('متلونه'), findsOneWidget);
    expect(find.text('په یوه لاس کې دوه هندواڼې نه کېږي'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );

    await tester.tap(find.text('په یوه لاس کې دوه هندواڼې نه کېږي'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(ProverbDetailPage), findsOneWidget);
    expect(find.text('When people say it'), findsOneWidget);
  });

  testWidgets('filters the list by search text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'guest');
    await tester.pump();

    expect(find.text('د مېلمه مالګه نه شمېرل کېږي'), findsOneWidget);
    expect(find.text('په یوه لاس کې دوه هندواڼې نه کېږي'), findsNothing);
  });

  testWidgets('favourites a proverb', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('د مېلمه مالګه نه شمېرل کېږي'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(ProverbDetailPage), findsOneWidget);
    await tester.tap(find.byTooltip('Save favourite'));
    await tester.pump();
    expect(find.byTooltip('Remove favourite'), findsOneWidget);
  });
}
