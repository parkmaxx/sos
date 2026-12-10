import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sos/data/mock_help_repository.dart';
import 'package:sos/main.dart';
import 'package:sos/models/help_request.dart';

void main() {
  testWidgets('목록·작성·상세가 목 데이터로 동작한다', (tester) async {
    final repository = MockHelpRepository(
      seed: [
        HelpRequest(
          id: 't1',
          title: '테스트 요청',
          description: '테스트 설명입니다.',
          category: '기타',
          radiusKm: 1.0,
          placeLabel: '테스트 · 근처',
          createdAt: DateTime(2026, 12, 10, 12),
        ),
      ],
    );

    await tester.pumpWidget(SosApp(repository: repository));

    expect(find.text('SOS'), findsOneWidget);
    expect(find.text('테스트 요청'), findsOneWidget);

    await tester.tap(find.text('테스트 요청'));
    await tester.pumpAndSettle();
    expect(find.text('요청 상세'), findsOneWidget);
    expect(find.text('테스트 설명입니다.'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('도움 요청'));
    await tester.pumpAndSettle();
    expect(find.text('도움 요청 작성'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), '새 도움 요청');
    await tester.enterText(
      find.byType(TextFormField).at(2),
      '목 저장소에 바로 쌓입니다.',
    );
    await tester.tap(find.text('게시하기'));
    await tester.pumpAndSettle();

    expect(find.text('요청 상세'), findsOneWidget);
    expect(find.text('새 도움 요청'), findsOneWidget);
    expect(repository.all.length, 2);
  });

  test('저장소는 잘못된 입력을 거절한다', () {
    final repository = MockHelpRepository(seed: const []);
    expect(
      () => repository.create(
        title: ' ',
        description: '설명',
        category: '기타',
        radiusKm: 1,
      ),
      throwsA(isA<ArgumentError>()),
    );
  });
}
