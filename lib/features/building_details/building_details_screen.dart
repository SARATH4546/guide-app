import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/models/building.dart';
import '../../data/models/navigation.dart';
import '../../data/repositories/campus_repository.dart';

class BuildingDetailsScreen extends StatelessWidget {
  final String buildingId;
  final Building? building;

  const BuildingDetailsScreen({
    super.key,
    required this.buildingId,
    this.building,
  });

  @override
  Widget build(BuildContext context) {
    final repository = context.watch<CampusRepository>();
    final buildingData = building ?? repository.getBuildingById(buildingId);

    if (buildingData == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Building Details')),
        body: const Center(child: Text('Building not found')),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(buildingData.name),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                    ],
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.business,
                    size: 100,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    buildingData.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Floors',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...buildingData.floors.map((floor) {
                    return _FloorCard(floor: floor, buildingId: buildingId);
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/map', extra: {
            'location': Location.fromBuilding(buildingData),
          });
        },
        icon: const Icon(Icons.map),
        label: const Text('View on Map'),
      ),
    );
  }
}

class _FloorCard extends StatelessWidget {
  final Floor floor;
  final String buildingId;

  const _FloorCard({
    required this.floor,
    required this.buildingId,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(
          'Floor ${floor.level}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('${floor.rooms.length} rooms'),
        children: floor.rooms.map((room) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(room.number),
            ),
            title: Text(room.name),
            subtitle: Text(room.description),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final location = Location.fromRoom(room, buildingId);
              context.push('/map', extra: {'location': location});
            },
          );
        }).toList(),
      ),
    );
  }
}
