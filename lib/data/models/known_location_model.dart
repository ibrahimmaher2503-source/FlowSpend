class KnownLocationModel {
  final String id;
  final String userId;
  final String name;
  final String categoryId;
  final double lat;
  final double lng;
  final int radiusMeters;
  final int visitCount;
  final DateTime? lastVisitedAt;

  const KnownLocationModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.categoryId,
    required this.lat,
    required this.lng,
    this.radiusMeters = 50,
    this.visitCount = 1,
    this.lastVisitedAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'name': name,
        'category_id': categoryId,
        'lat': lat,
        'lng': lng,
        'radius_meters': radiusMeters,
        'visit_count': visitCount,
        'last_visited_at': lastVisitedAt?.toIso8601String(),
      };

  factory KnownLocationModel.fromMap(Map<String, dynamic> map) =>
      KnownLocationModel(
        id: map['id'] as String,
        userId: map['user_id'] as String,
        name: map['name'] as String,
        categoryId: map['category_id'] as String,
        lat: (map['lat'] as num).toDouble(),
        lng: (map['lng'] as num).toDouble(),
        radiusMeters: (map['radius_meters'] as int?) ?? 50,
        visitCount: (map['visit_count'] as int?) ?? 1,
        lastVisitedAt: map['last_visited_at'] != null
            ? DateTime.tryParse(map['last_visited_at'] as String)
            : null,
      );

  KnownLocationModel copyWith({
    String? name,
    String? categoryId,
    int? radiusMeters,
    int? visitCount,
    DateTime? lastVisitedAt,
  }) =>
      KnownLocationModel(
        id: id,
        userId: userId,
        name: name ?? this.name,
        categoryId: categoryId ?? this.categoryId,
        lat: lat,
        lng: lng,
        radiusMeters: radiusMeters ?? this.radiusMeters,
        visitCount: visitCount ?? this.visitCount,
        lastVisitedAt: lastVisitedAt ?? this.lastVisitedAt,
      );
}
