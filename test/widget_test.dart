import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mataluna/domain/entities/proverb.dart';
import 'package:mataluna/main.dart';
import 'package:mataluna/presentation/pages/home_page.dart';
import 'package:mataluna/presentation/pages/proverb_detail_page.dart';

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
    await tester.pumpWidget(const MatalunaApp());
    await tester.pumpAndSettle();

    expect(find.text('متلونه'), findsOneWidget);
    expect(find.text('په یوه لاس کې دوه هندواڼې نه کېږي'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );

    await tester.tap(find.text('په یوه لاس کې دوه هندواڼې نه کېږي'));
    await tester.pumpAndSettle();

    expect(find.byType(ProverbDetailPage), findsOneWidget);
    expect(find.text('When people say it'), findsOneWidget);
  });
}
