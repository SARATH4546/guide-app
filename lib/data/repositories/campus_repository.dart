import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/building.dart';
import '../models/navigation.dart';
import '../local/local_database.dart';
import 'dart:math' as math;

class CampusRepository extends ChangeNotifier {
  List<Building> _buildings = [];
  Location? _currentLocation;
  bool _isLoading = false;
  String? _error;

  List<Building> get buildings => _buildings;
  Location? get currentLocation => _currentLocation;
  bool get isLoading => _isLoading;
  String? get error => _error;

  CampusRepository() {
    _loadCampusData();
  }

  Future<void> _loadCampusData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Try to load from local database first
      final localBuildings = LocalDatabase.getAllBuildings();
      
      if (localBuildings.isNotEmpty) {
        _buildings = localBuildings;
      } else {
        // Load from bundled JSON if database is empty
        await _loadFromAssets();
      }
      
      _error = null;
    } catch (e) {
      _error = 'Failed to load campus data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadFromAssets() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/data/campus_data.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      
      final List<dynamic> buildingsJson = jsonData['buildings'] as List;
      _buildings = buildingsJson
          .map((json) => Building.fromJson(json as Map<String, dynamic>))
          .toList();
      
      // Save to local database
      await LocalDatabase.saveBuildings(_buildings);
    } catch (e) {
      throw Exception('Failed to load campus data from assets: $e');
    }
  }

  Future<void> refreshData() async {
    await _loadCampusData();
  }

  Building? getBuildingById(String id) {
    try {
      return _buildings.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  Room? getRoomById(String buildingId, String roomId) {
    final building = getBuildingById(buildingId);
    if (building == null) return null;

    for (final floor in building.floors) {
      try {
        return floor.rooms.firstWhere((r) => r.id == roomId);
      } catch (e) {
        continue;
      }
    }
    return null;
  }

  List<Building> searchBuildings(String query) {
    if (query.isEmpty) return _buildings;

    final lowerQuery = query.toLowerCase();
    return _buildings.where((building) {
      return building.name.toLowerCase().contains(lowerQuery) ||
          building.description.toLowerCase().contains(lowerQuery) ||
          building.type.toString().toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<Room> searchRooms(String query) {
    if (query.isEmpty) return [];

    final lowerQuery = query.toLowerCase();
    final List<Room> results = [];

    for (final building in _buildings) {
      for (final floor in building.floors) {
        for (final room in floor.rooms) {
          if (room.name.toLowerCase().contains(lowerQuery) ||
              room.number.toLowerCase().contains(lowerQuery) ||
              room.description.toLowerCase().contains(lowerQuery)) {
            results.add(room);
          }
        }
      }
    }

    return results;
  }

  List<dynamic> searchAll(String query) {
    final buildings = searchBuildings(query);
    final rooms = searchRooms(query);
    return [...buildings, ...rooms];
  }

  void setCurrentLocation(Location location) {
    _currentLocation = location;
    notifyListeners();
  }

  Location? getLocationFromQRCode(String qrCode) {
    return LocalDatabase.getLocationByQRCode(qrCode);
  }

  NavigationPath? findPath(Location start, Location destination) {
    // Simple pathfinding implementation
    // In production, this would use A* or Dijkstra's algorithm
    
    final steps = <PathStep>[];
    double totalDistance = 0;

    // Calculate straight-line distance
    final distance = _calculateDistance(
      start.position,
      destination.position,
    );
    totalDistance = distance;

    // Create simple path steps
    steps.add(PathStep(
      stepNumber: 1,
      instruction: 'Head towards ${destination.name}',
      direction: Direction.straight,
      distanceMeters: distance,
      position: start.position,
      landmark: start.name,
    ));

    // Check if floor transition is needed
    if (start.floorId != destination.floorId && 
        start.buildingId == destination.buildingId) {
      final building = getBuildingById(start.buildingId!);
      if (building != null) {
        final startFloor = building.floors.firstWhere(
          (f) => f.id == start.floorId,
          orElse: () => building.floors.first,
        );
        final destFloor = building.floors.firstWhere(
          (f) => f.id == destination.floorId,
          orElse: () => building.floors.first,
        );

        steps.add(PathStep(
          stepNumber: 2,
          instruction: 'Change floors',
          direction: Direction.straight,
          distanceMeters: 20,
          position: start.position,
          floorTransition: FloorTransition(
            fromFloor: startFloor.level,
            toFloor: destFloor.level,
            type: TransitionType.stairs,
            position: start.position,
          ),
        ));
        totalDistance += 20;
      }
    }

    steps.add(PathStep(
      stepNumber: steps.length + 1,
      instruction: 'You have arrived at ${destination.name}',
      direction: Direction.straight,
      distanceMeters: 0,
      position: destination.position,
      landmark: destination.name,
    ));

    // Estimate walking time (average speed: 1.4 m/s or 5 km/h)
    final estimatedTime = totalDistance / 1.4 / 60; // in minutes

    return NavigationPath(
      start: start,
      destination: destination,
      steps: steps,
      estimatedTimeMinutes: estimatedTime,
      distanceMeters: totalDistance,
    );
  }

  double _calculateDistance(Position p1, Position p2) {
    // Simple Euclidean distance
    // In production, this would account for actual walkable paths
    final dx = p2.x - p1.x;
    final dy = p2.y - p1.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  List<Building> getBuildingsByType(BuildingType type) {
    return _buildings.where((b) => b.type == type).toList();
  }

  List<Room> getRoomsByType(RoomType type) {
    final List<Room> results = [];
    for (final building in _buildings) {
      for (final floor in building.floors) {
        results.addAll(floor.rooms.where((r) => r.type == type));
      }
    }
    return results;
  }
}
