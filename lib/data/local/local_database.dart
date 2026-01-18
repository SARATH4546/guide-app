import 'package:hive_flutter/hive_flutter.dart';
import '../models/building.dart';
import '../models/navigation.dart';

class LocalDatabase {
  static const String _buildingsBox = 'buildings';
  static const String _settingsBox = 'settings';
  static const String _searchHistoryBox = 'search_history';

  static Future<void> initialize() async {
    // Register Hive adapters
    Hive.registerAdapter(BuildingAdapter());
    Hive.registerAdapter(BuildingTypeAdapter());
    Hive.registerAdapter(PositionAdapter());
    Hive.registerAdapter(FloorAdapter());
    Hive.registerAdapter(RoomAdapter());
    Hive.registerAdapter(RoomTypeAdapter());
    Hive.registerAdapter(NavigationPathAdapter());
    Hive.registerAdapter(LocationAdapter());
    Hive.registerAdapter(LocationTypeAdapter());
    Hive.registerAdapter(PathStepAdapter());
    Hive.registerAdapter(DirectionAdapter());
    Hive.registerAdapter(FloorTransitionAdapter());
    Hive.registerAdapter(TransitionTypeAdapter());

    // Open boxes
    await Hive.openBox<Building>(_buildingsBox);
    await Hive.openBox(_settingsBox);
    await Hive.openBox<String>(_searchHistoryBox);
  }

  static Box<Building> get buildingsBox => Hive.box<Building>(_buildingsBox);
  static Box get settingsBox => Hive.box(_settingsBox);
  static Box<String> get searchHistoryBox => Hive.box<String>(_searchHistoryBox);

  // Buildings operations
  static Future<void> saveBuilding(Building building) async {
    await buildingsBox.put(building.id, building);
  }

  static Future<void> saveBuildings(List<Building> buildings) async {
    final Map<String, Building> buildingMap = {
      for (var building in buildings) building.id: building
    };
    await buildingsBox.putAll(buildingMap);
  }

  static Building? getBuilding(String id) {
    return buildingsBox.get(id);
  }

  static List<Building> getAllBuildings() {
    return buildingsBox.values.toList();
  }

  static Future<void> deleteBuilding(String id) async {
    await buildingsBox.delete(id);
  }

  static Future<void> clearAllBuildings() async {
    await buildingsBox.clear();
  }

  // Settings operations
  static Future<void> saveSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  static T? getSetting<T>(String key, {T? defaultValue}) {
    return settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  // Search history operations
  static Future<void> addSearchHistory(String query) async {
    final history = getSearchHistory();
    
    // Remove if already exists to avoid duplicates
    history.remove(query);
    
    // Add to beginning
    history.insert(0, query);
    
    // Keep only last 20 searches
    if (history.length > 20) {
      history.removeRange(20, history.length);
    }
    
    await searchHistoryBox.clear();
    await searchHistoryBox.addAll(history);
  }

  static List<String> getSearchHistory() {
    return searchHistoryBox.values.toList();
  }

  static Future<void> clearSearchHistory() async {
    await searchHistoryBox.clear();
  }

  // QR Code lookup
  static Location? getLocationByQRCode(String qrCode) {
    // QR Code format: CAMPUS:BUILDING_ID:ROOM_ID or CAMPUS:BUILDING_ID
    final parts = qrCode.split(':');
    
    if (parts.length < 2 || parts[0] != 'CAMPUS') {
      return null;
    }

    final buildingId = parts.length > 1 ? parts[1] : null;
    final roomId = parts.length > 3 ? parts[3] : null;

    if (buildingId == null) return null;

    final building = getBuilding(buildingId);
    if (building == null) return null;

    if (roomId != null) {
      // Find room in building
      for (final floor in building.floors) {
        final room = floor.rooms.firstWhere(
          (r) => r.id == roomId,
          orElse: () => floor.rooms.first,
        );
        if (room.id == roomId) {
          return Location.fromRoom(room, buildingId);
        }
      }
    }

    // Return building location if room not found
    return Location.fromBuilding(building);
  }

  static Future<void> close() async {
    await Hive.close();
  }
}
