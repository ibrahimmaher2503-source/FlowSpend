import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

import '../core/config/hive_config.dart';
import '../data/models/known_location_model.dart';

class GeoService {
  static const double _radiusMeters = 50.0;

  Future<bool> requestPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  Future<Position?> getCurrentPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 5),
        ),
      );
    } catch (_) {
      return null;
    }
  }

  Future<bool> isServiceEnabled() => Geolocator.isLocationServiceEnabled();

  Box get _box => Hive.box(HiveConfig.settingsBox);

  /// Check if current position matches any saved location within radius.
  Future<KnownLocationModel?> checkNearbyLocation(Position current) async {
    final locations = _loadLocations();

    for (final loc in locations) {
      final dist = Geolocator.distanceBetween(
        current.latitude,
        current.longitude,
        loc.lat,
        loc.lng,
      );
      if (dist <= _radiusMeters) {
        await _incrementVisit(loc.id);
        return loc;
      }
    }
    return null;
  }

  Future<void> saveLocation({
    required String name,
    required Position position,
    required String categoryId,
    required String userId,
  }) async {
    final loc = KnownLocationModel(
      id: const Uuid().v4(),
      userId: userId,
      name: name,
      categoryId: categoryId,
      lat: position.latitude,
      lng: position.longitude,
      radiusMeters: _radiusMeters.toInt(),
      visitCount: 1,
    );

    final rawList = (_box.get('known_locations') as List?) ?? [];
    rawList.add(loc.toMap());
    await _box.put('known_locations', rawList);
  }

  Future<void> deleteLocation(String locationId) async {
    final rawList = (_box.get('known_locations') as List?) ?? [];
    rawList.removeWhere((e) {
      final map = Map<String, dynamic>.from(e as Map);
      return map['id'] == locationId;
    });
    await _box.put('known_locations', rawList);
  }

  List<KnownLocationModel> getSavedLocations() => _loadLocations();

  double distanceBetween(Position a, Position b) => Geolocator.distanceBetween(
        a.latitude,
        a.longitude,
        b.latitude,
        b.longitude,
      );

  List<KnownLocationModel> _loadLocations() {
    final rawList = (_box.get('known_locations') as List?) ?? [];
    return rawList
        .map(
          (e) => KnownLocationModel.fromMap(
            Map<String, dynamic>.from(e as Map),
          ),
        )
        .toList();
  }

  Future<void> _incrementVisit(String locationId) async {
    final rawList = (_box.get('known_locations') as List?) ?? [];
    final updated = rawList.map((e) {
      final map = Map<String, dynamic>.from(e as Map);
      if (map['id'] == locationId) {
        map['visit_count'] = ((map['visit_count'] as int?) ?? 1) + 1;
        map['last_visited_at'] = DateTime.now().toIso8601String();
      }
      return map;
    }).toList();
    await _box.put('known_locations', updated);
  }
}

final geoServiceProvider = Provider((_) => GeoService());
