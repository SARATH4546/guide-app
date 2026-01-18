import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/building.dart';
import '../../data/models/navigation.dart';
import '../../data/repositories/campus_repository.dart';

class MapScreen extends StatefulWidget {
  final Location? initialLocation;

  const MapScreen({super.key, this.initialLocation});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TransformationController _transformationController =
      TransformationController();
  Location? _selectedLocation;
  Location? _currentLocation;

  @override
  void initState() {
    super.initState();
    _currentLocation = widget.initialLocation;
    if (_currentLocation != null) {
      // Center on initial location
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _centerOnLocation(_currentLocation!);
      });
    }
  }

  void _centerOnLocation(Location location) {
    // Simple centering - in production would calculate proper transform
    final matrix = Matrix4.identity()
      ..translate(-location.position.x * 2, -location.position.y * 2)
      ..scale(2.0);
    _transformationController.value = matrix;
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repository = context.watch<CampusRepository>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Map'),
        actions: [
          if (_currentLocation != null)
            IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: () => _centerOnLocation(_currentLocation!),
              tooltip: 'Center on current location',
            ),
        ],
      ),
      body: Stack(
        children: [
          // Interactive Map
          InteractiveViewer(
            transformationController: _transformationController,
            minScale: 0.5,
            maxScale: 4.0,
            boundaryMargin: const EdgeInsets.all(100),
            child: Container(
              width: 1000,
              height: 1000,
              color: theme.brightness == Brightness.dark
                  ? const Color(0xFF1E293B)
                  : const Color(0xFFF1F5F9),
              child: CustomPaint(
                painter: CampusMapPainter(
                  buildings: repository.buildings,
                  currentLocation: _currentLocation,
                  selectedLocation: _selectedLocation,
                  theme: theme,
                ),
                child: GestureDetector(
                  onTapUp: (details) {
                    _handleMapTap(details.localPosition, repository);
                  },
                ),
              ),
            ),
          ),

          // Current Location Info
          if (_currentLocation != null)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Current Location',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              _currentLocation!.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Map Controls
          Positioned(
            right: 16,
            bottom: 100,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'zoom_in',
                  onPressed: _zoomIn,
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'zoom_out',
                  onPressed: _zoomOut,
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Show building list
          _showBuildingList(context, repository);
        },
        icon: const Icon(Icons.list),
        label: const Text('Buildings'),
      ),
    );
  }

  void _zoomIn() {
    final matrix = _transformationController.value.clone();
    matrix.scale(1.2);
    _transformationController.value = matrix;
  }

  void _zoomOut() {
    final matrix = _transformationController.value.clone();
    matrix.scale(0.8);
    _transformationController.value = matrix;
  }

  void _handleMapTap(Offset position, CampusRepository repository) {
    // Find building at tap position
    for (final building in repository.buildings) {
      final buildingRect = Rect.fromCenter(
        center: Offset(building.position.x, building.position.y),
        width: 80,
        height: 80,
      );

      if (buildingRect.contains(position)) {
        setState(() {
          _selectedLocation = Location.fromBuilding(building);
        });
        _showLocationDetails(building);
        break;
      }
    }
  }

  void _showLocationDetails(Building building) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              building.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              building.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      // Navigate to building details
                    },
                    icon: const Icon(Icons.info),
                    label: const Text('Details'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _currentLocation != null
                        ? () {
                            Navigator.pop(context);
                            _startNavigation(building);
                          }
                        : null,
                    icon: const Icon(Icons.directions),
                    label: const Text('Navigate'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _startNavigation(Building building) {
    if (_currentLocation == null) return;

    final repository = context.read<CampusRepository>();
    final destination = Location.fromBuilding(building);
    final path = repository.findPath(_currentLocation!, destination);

    if (path != null) {
      Navigator.pushNamed(
        context,
        '/navigation',
        arguments: {'path': path},
      );
    }
  }

  void _showBuildingList(BuildContext context, CampusRepository repository) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListView.builder(
        itemCount: repository.buildings.length,
        itemBuilder: (context, index) {
          final building = repository.buildings[index];
          return ListTile(
            leading: const Icon(Icons.business),
            title: Text(building.name),
            subtitle: Text(building.description),
            onTap: () {
              Navigator.pop(context);
              final location = Location.fromBuilding(building);
              _centerOnLocation(location);
              setState(() {
                _selectedLocation = location;
              });
            },
          );
        },
      ),
    );
  }
}

class CampusMapPainter extends CustomPainter {
  final List<Building> buildings;
  final Location? currentLocation;
  final Location? selectedLocation;
  final ThemeData theme;

  CampusMapPainter({
    required this.buildings,
    required this.currentLocation,
    required this.selectedLocation,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw grid
    _drawGrid(canvas, size);

    // Draw buildings
    for (final building in buildings) {
      _drawBuilding(canvas, building);
    }

    // Draw current location marker
    if (currentLocation != null) {
      _drawCurrentLocationMarker(canvas, currentLocation!);
    }

    // Draw selected location marker
    if (selectedLocation != null && selectedLocation != currentLocation) {
      _drawSelectedLocationMarker(canvas, selectedLocation!);
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.brightness == Brightness.dark
          ? Colors.white.withOpacity(0.05)
          : Colors.black.withOpacity(0.05)
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 50) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += 50) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  void _drawBuilding(Canvas canvas, Building building) {
    final rect = Rect.fromCenter(
      center: Offset(building.position.x, building.position.y),
      width: 80,
      height: 80,
    );

    final paint = Paint()
      ..color = _getBuildingColor(building.type)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = theme.colorScheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      paint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      borderPaint,
    );

    // Draw building name
    final textPainter = TextPainter(
      text: TextSpan(
        text: building.name,
        style: TextStyle(
          color: theme.brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 2,
      textAlign: TextAlign.center,
    );

    textPainter.layout(maxWidth: 70);
    textPainter.paint(
      canvas,
      Offset(
        building.position.x - textPainter.width / 2,
        building.position.y - textPainter.height / 2,
      ),
    );
  }

  void _drawCurrentLocationMarker(Canvas canvas, Location location) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(
      Offset(location.position.x, location.position.y),
      15,
      borderPaint,
    );

    canvas.drawCircle(
      Offset(location.position.x, location.position.y),
      12,
      paint,
    );
  }

  void _drawSelectedLocationMarker(Canvas canvas, Location location) {
    final paint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(location.position.x, location.position.y),
      10,
      paint,
    );
  }

  Color _getBuildingColor(BuildingType type) {
    switch (type) {
      case BuildingType.academic:
        return Colors.blue.withOpacity(0.3);
      case BuildingType.library:
        return Colors.purple.withOpacity(0.3);
      case BuildingType.laboratory:
        return Colors.green.withOpacity(0.3);
      case BuildingType.cafeteria:
        return Colors.orange.withOpacity(0.3);
      case BuildingType.hostel:
        return Colors.pink.withOpacity(0.3);
      case BuildingType.sports:
        return Colors.teal.withOpacity(0.3);
      default:
        return Colors.grey.withOpacity(0.3);
    }
  }

  @override
  bool shouldRepaint(covariant CampusMapPainter oldDelegate) {
    return oldDelegate.currentLocation != currentLocation ||
        oldDelegate.selectedLocation != selectedLocation ||
        oldDelegate.buildings != buildings;
  }
}
