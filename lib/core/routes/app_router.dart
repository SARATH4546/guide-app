import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/qr_scanner/qr_scanner_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/navigation/navigation_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/building_details/building_details_screen.dart';
import '../../data/models/building.dart';
import '../../data/models/navigation.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/map',
        name: 'map',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return MapScreen(
            initialLocation: extra?['location'] as Location?,
          );
        },
      ),
      GoRoute(
        path: '/qr-scanner',
        name: 'qr-scanner',
        builder: (context, state) => const QRScannerScreen(),
      ),
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/navigation',
        name: 'navigation',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return NavigationScreen(
            path: extra['path'] as NavigationPath,
          );
        },
      ),
      GoRoute(
        path: '/building/:id',
        name: 'building-details',
        builder: (context, state) {
          final buildingId = state.pathParameters['id']!;
          final building = state.extra as Building?;
          return BuildingDetailsScreen(
            buildingId: buildingId,
            building: building,
          );
        },
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
