import 'package:flutter/foundation.dart';

import '../models/help_request.dart';

/// 인메모리 목 저장소. 시크릿·네트워크·지갑 없음.
class MockHelpRepository extends ChangeNotifier {
  MockHelpRepository({List<HelpRequest>? seed})
      : _items = List<HelpRequest>.from(seed ?? _defaultSeed);

  final List<HelpRequest> _items;

  static final List<HelpRequest> _defaultSeed = [
    HelpRequest(
      id: 'mock-1',
      title: '이케아 책장 조립 도와주세요',
      description: '혼자 들기 무거운 부품이 있어요. 1시간 정도면 됩니다.',
      category: '수리/공구',
      radiusKm: 2.0,
      placeLabel: '근처 · 약 0.8km',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    HelpRequest(
      id: 'mock-2',
      title: '와이파이 공유기 설치',
      description: '새 공유기 케이블만 연결하면 됩니다. 설명서 함께 볼 수 있으면 좋아요.',
      category: '기술/디지털',
      radiusKm: 1.5,
      placeLabel: '근처 · 약 1.1km',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    HelpRequest(
      id: 'mock-3',
      title: '강아지 30분 산책',
      description: '소형견입니다. 목줄·배변봉투 준비되어 있어요.',
      category: '반려동물',
      radiusKm: 3.0,
      placeLabel: '근처 · 약 2.4km',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<HelpRequest> get all {
    final copy = List<HelpRequest>.from(_items);
    copy.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(copy);
  }

  HelpRequest? findById(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  HelpRequest create({
    required String title,
    required String description,
    required String category,
    required double radiusKm,
    String placeLabel = '내가 올린 요청 · 근처',
  }) {
    final trimmedTitle = title.trim();
    final trimmedDescription = description.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('제목을 입력해 주세요.');
    }
    if (trimmedDescription.isEmpty) {
      throw ArgumentError('설명을 입력해 주세요.');
    }
    if (!helpCategories.contains(category)) {
      throw ArgumentError('카테고리를 선택해 주세요.');
    }
    if (radiusKm < 0.1 || radiusKm > 50) {
      throw ArgumentError('반경은 0.1km~50km 사이로 입력해 주세요.');
    }

    final created = HelpRequest(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      title: trimmedTitle,
      description: trimmedDescription,
      category: category,
      radiusKm: radiusKm,
      placeLabel: placeLabel,
      createdAt: DateTime.now(),
    );
    _items.insert(0, created);
    notifyListeners();
    return created;
  }
}
