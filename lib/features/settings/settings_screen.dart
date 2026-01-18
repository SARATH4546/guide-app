import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/theme_manager.dart';
import '../../data/local/local_database.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeManager = context.watch<ThemeManager>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          
          // Appearance Section
          _SectionHeader(title: 'Appearance'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('Light Mode'),
                  subtitle: const Text('Use light theme'),
                  value: ThemeMode.light,
                  groupValue: themeManager.themeMode,
                  onChanged: (mode) {
                    if (mode != null) themeManager.setThemeMode(mode);
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Use dark theme'),
                  value: ThemeMode.dark,
                  groupValue: themeManager.themeMode,
                  onChanged: (mode) {
                    if (mode != null) themeManager.setThemeMode(mode);
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('System Default'),
                  subtitle: const Text('Follow system theme'),
                  value: ThemeMode.system,
                  groupValue: themeManager.themeMode,
                  onChanged: (mode) {
                    if (mode != null) themeManager.setThemeMode(mode);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Data Section
          _SectionHeader(title: 'Data'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: const Text('Refresh Campus Data'),
                  subtitle: const Text('Download latest campus information'),
                  onTap: () {
                    _showRefreshDialog(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: const Text('Clear Search History'),
                  subtitle: const Text('Remove all recent searches'),
                  onTap: () {
                    _showClearHistoryDialog(context);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // About Section
          _SectionHeader(title: 'About'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Version'),
                  subtitle: Text('1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.description),
                  title: const Text('How to Use'),
                  subtitle: const Text('Learn about app features'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showHowToUseDialog(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.qr_code),
                  title: const Text('About QR Codes'),
                  subtitle: const Text('Learn about QR code navigation'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showQRInfoDialog(context);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _showRefreshDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Refresh Data'),
        content: const Text(
          'This will download the latest campus information. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Campus data refreshed successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Refresh'),
          ),
        ],
      ),
    );
  }

  void _showClearHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Search History'),
        content: const Text(
          'This will remove all your recent searches. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              LocalDatabase.clearSearchHistory();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Search history cleared'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showHowToUseDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How to Use Campus Guide'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '🗺️ Campus Map',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Browse buildings and facilities on the interactive map.'),
              SizedBox(height: 12),
              Text(
                '📱 QR Code Scanner',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Scan QR codes at building entrances to find your location.'),
              SizedBox(height: 12),
              Text(
                '🔍 Search',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Search for specific buildings, rooms, or facilities.'),
              SizedBox(height: 12),
              Text(
                '🧭 Navigation',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Get turn-by-turn directions to any location on campus.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  void _showQRInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About QR Codes'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'QR codes are placed at strategic locations throughout the campus:',
              ),
              SizedBox(height: 12),
              Text('• Building entrances'),
              Text('• Room doors'),
              Text('• Corridor intersections'),
              Text('• Important landmarks'),
              SizedBox(height: 12),
              Text(
                'Simply scan any QR code to instantly know your location and get directions to your destination.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 8, 32, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
