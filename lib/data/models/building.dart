import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'building.g.dart';

@HiveType(typeId: 0)
class Building extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final BuildingType type;

  @HiveField(4)
  final Position position;

  @HiveField(5)
  final List<Floor> floors;

  @HiveField(6)
  final String qrCode;

  @HiveField(7)
  final String? imageUrl;

  Building({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.position,
    required this.floors,
    required this.qrCode,
    this.imageUrl,
  });

  factory Building.fromJson(Map<String, dynamic> json) {
    return Building(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      type: BuildingType.values.firstWhere(
        (e) => e.toString() == 'BuildingType.${json['type']}',
      ),
      position: Position.fromJson(json['position'] as Map<String, dynamic>),
      floors: (json['floors'] as List)
          .map((f) => Floor.fromJson(f as Map<String, dynamic>))
          .toList(),
      qrCode: json['qrCode'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type.toString().split('.').last,
      'position': position.toJson(),
      'floors': floors.map((f) => f.toJson()).toList(),
      'qrCode': qrCode,
      'imageUrl': imageUrl,
    };
  }
}

@HiveType(typeId: 1)
enum BuildingType {
  @HiveField(0)
  academic,
  @HiveField(1)
  administrative,
  @HiveField(2)
  library,
  @HiveField(3)
  hostel,
  @HiveField(4)
  cafeteria,
  @HiveField(5)
  sports,
  @HiveField(6)
  laboratory,
  @HiveField(7)
  auditorium,
  @HiveField(8)
  other,
}

@HiveType(typeId: 2)
class Position {
  @HiveField(0)
  final double x;

  @HiveField(1)
  final double y;

  @HiveField(2)
  final String? floorId;

  Position({
    required this.x,
    required this.y,
    this.floorId,
  });

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      floorId: json['floorId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'x': x,
      'y': y,
      'floorId': floorId,
    };
  }
}

@HiveType(typeId: 3)
class Floor {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int level;

  @HiveField(2)
  final String buildingId;

  @HiveField(3)
  final List<Room> rooms;

  @HiveField(4)
  final String? mapImagePath;

  Floor({
    required this.id,
    required this.level,
    required this.buildingId,
    required this.rooms,
    this.mapImagePath,
  });

  factory Floor.fromJson(Map<String, dynamic> json) {
    return Floor(
      id: json['id'] as String,
      level: json['level'] as int,
      buildingId: json['buildingId'] as String,
      rooms: (json['rooms'] as List)
          .map((r) => Room.fromJson(r as Map<String, dynamic>))
          .toList(),
      mapImagePath: json['mapImagePath'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'level': level,
      'buildingId': buildingId,
      'rooms': rooms.map((r) => r.toJson()).toList(),
      'mapImagePath': mapImagePath,
    };
  }
}

@HiveType(typeId: 4)
class Room {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String number;

  @HiveField(3)
  final RoomType type;

  @HiveField(4)
  final String floorId;

  @HiveField(5)
  final Position position;

  @HiveField(6)
  final String qrCode;

  @HiveField(7)
  final String description;

  @HiveField(8)
  final int? capacity;

  Room({
    required this.id,
    required this.name,
    required this.number,
    required this.type,
    required this.floorId,
    required this.position,
    required this.qrCode,
    required this.description,
    this.capacity,
  });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'] as String,
      name: json['name'] as String,
      number: json['number'] as String,
      type: RoomType.values.firstWhere(
        (e) => e.toString() == 'RoomType.${json['type']}',
      ),
      floorId: json['floorId'] as String,
      position: Position.fromJson(json['position'] as Map<String, dynamic>),
      qrCode: json['qrCode'] as String,
      description: json['description'] as String,
      capacity: json['capacity'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'number': number,
      'type': type.toString().split('.').last,
      'floorId': floorId,
      'position': position.toJson(),
      'qrCode': qrCode,
      'description': description,
      'capacity': capacity,
    };
  }
}

@HiveType(typeId: 5)
enum RoomType {
  @HiveField(0)
  classroom,
  @HiveField(1)
  laboratory,
  @HiveField(2)
  office,
  @HiveField(3)
  library,
  @HiveField(4)
  cafeteria,
  @HiveField(5)
  restroom,
  @HiveField(6)
  auditorium,
  @HiveField(7)
  seminarHall,
  @HiveField(8)
  other,
}
