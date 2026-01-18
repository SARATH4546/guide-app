import 'package:hive/hive.dart';
import 'building.dart';

part 'navigation.g.dart';

@HiveType(typeId: 6)
class NavigationPath {
  @HiveField(0)
  final Location start;

  @HiveField(1)
  final Location destination;

  @HiveField(2)
  final List<PathStep> steps;

  @HiveField(3)
  final double estimatedTimeMinutes;

  @HiveField(4)
  final double distanceMeters;

  NavigationPath({
    required this.start,
    required this.destination,
    required this.steps,
    required this.estimatedTimeMinutes,
    required this.distanceMeters,
  });
}

@HiveType(typeId: 7)
class Location {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final LocationType type;

  @HiveField(3)
  final Position position;

  @HiveField(4)
  final String? buildingId;

  @HiveField(5)
  final String? floorId;

  @HiveField(6)
  final String? roomId;

  Location({
    required this.id,
    required this.name,
    required this.type,
    required this.position,
    this.buildingId,
    this.floorId,
    this.roomId,
  });

  factory Location.fromBuilding(Building building) {
    return Location(
      id: building.id,
      name: building.name,
      type: LocationType.building,
      position: building.position,
      buildingId: building.id,
    );
  }

  factory Location.fromRoom(Room room, String buildingId) {
    return Location(
      id: room.id,
      name: room.name,
      type: LocationType.room,
      position: room.position,
      buildingId: buildingId,
      floorId: room.floorId,
      roomId: room.id,
    );
  }
}

@HiveType(typeId: 8)
enum LocationType {
  @HiveField(0)
  building,
  @HiveField(1)
  room,
  @HiveField(2)
  landmark,
  @HiveField(3)
  entrance,
}

@HiveType(typeId: 9)
class PathStep {
  @HiveField(0)
  final int stepNumber;

  @HiveField(1)
  final String instruction;

  @HiveField(2)
  final Direction direction;

  @HiveField(3)
  final double distanceMeters;

  @HiveField(4)
  final Position position;

  @HiveField(5)
  final String? landmark;

  @HiveField(6)
  final FloorTransition? floorTransition;

  PathStep({
    required this.stepNumber,
    required this.instruction,
    required this.direction,
    required this.distanceMeters,
    required this.position,
    this.landmark,
    this.floorTransition,
  });

  String get formattedInstruction {
    if (floorTransition != null) {
      return floorTransition!.type == TransitionType.stairs
          ? 'Take stairs to Floor ${floorTransition!.toFloor}'
          : 'Take elevator to Floor ${floorTransition!.toFloor}';
    }
    
    String distanceStr = distanceMeters < 100
        ? '${distanceMeters.toInt()}m'
        : '${(distanceMeters / 100).toStringAsFixed(1)}00m';
    
    String directionStr = direction.displayName;
    String landmarkStr = landmark != null ? ' at $landmark' : '';
    
    return '$directionStr for $distanceStr$landmarkStr';
  }
}

@HiveType(typeId: 10)
enum Direction {
  @HiveField(0)
  straight,
  @HiveField(1)
  left,
  @HiveField(2)
  right,
  @HiveField(3)
  slightLeft,
  @HiveField(4)
  slightRight,
  @HiveField(5)
  sharpLeft,
  @HiveField(6)
  sharpRight,
  @HiveField(7)
  uTurn,
}

extension DirectionExtension on Direction {
  String get displayName {
    switch (this) {
      case Direction.straight:
        return 'Go straight';
      case Direction.left:
        return 'Turn left';
      case Direction.right:
        return 'Turn right';
      case Direction.slightLeft:
        return 'Bear slightly left';
      case Direction.slightRight:
        return 'Bear slightly right';
      case Direction.sharpLeft:
        return 'Turn sharp left';
      case Direction.sharpRight:
        return 'Turn sharp right';
      case Direction.uTurn:
        return 'Make a U-turn';
    }
  }

  String get icon {
    switch (this) {
      case Direction.straight:
        return '↑';
      case Direction.left:
        return '←';
      case Direction.right:
        return '→';
      case Direction.slightLeft:
        return '↖';
      case Direction.slightRight:
        return '↗';
      case Direction.sharpLeft:
        return '⬅';
      case Direction.sharpRight:
        return '➡';
      case Direction.uTurn:
        return '↩';
    }
  }
}

@HiveType(typeId: 11)
class FloorTransition {
  @HiveField(0)
  final int fromFloor;

  @HiveField(1)
  final int toFloor;

  @HiveField(2)
  final TransitionType type;

  @HiveField(3)
  final Position position;

  FloorTransition({
    required this.fromFloor,
    required this.toFloor,
    required this.type,
    required this.position,
  });
}

@HiveType(typeId: 12)
enum TransitionType {
  @HiveField(0)
  stairs,
  @HiveField(1)
  elevator,
  @HiveField(2)
  ramp,
}
