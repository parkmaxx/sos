/// 도움 요청 한 건. 지갑·온체인 필드 없음(로컬/목 전용).
class HelpRequest {
  const HelpRequest({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.radiusKm,
    required this.createdAt,
    this.placeLabel = '근처',
  });

  final String id;
  final String title;
  final String description;
  final String category;

  /// 노출 반경(km). GPS 실측 없이 목 값.
  final double radiusKm;

  /// 대략 위치 라벨(정확한 주소 없음).
  final String placeLabel;
  final DateTime createdAt;

  HelpRequest copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    double? radiusKm,
    String? placeLabel,
    DateTime? createdAt,
  }) {
    return HelpRequest(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      radiusKm: radiusKm ?? this.radiusKm,
      placeLabel: placeLabel ?? this.placeLabel,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// MVP에서 쓰는 카테고리(기능 명세서 대분류의 짧은 목록).
const List<String> helpCategories = [
  '물리적 도움',
  '기술/디지털',
  '생활/가사',
  '교육/학습',
  '건강/케어',
  '반려동물',
  '수리/공구',
  '기타',
];
