import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/primary_button.dart';

class DriverDashboard extends ConsumerStatefulWidget {
  const DriverDashboard({super.key});

  @override
  ConsumerState<DriverDashboard> createState() => _DriverDashboardState();
}

class _DriverDashboardState extends ConsumerState<DriverDashboard> {
  bool _isTripActive = false;
  late MapController _mapController;
  final GeoPoint _initialPosition =
      GeoPoint(latitude: 12.9716, longitude: 77.5946);

  @override
  void initState() {
    super.initState();
    _mapController = MapController(initPosition: _initialPosition);
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _toggleTrip() {
    setState(() {
      _isTripActive = !_isTripActive;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isTripActive
            ? 'Trip Started! Sharing location...'
            : 'Trip Ended.'),
        backgroundColor: _isTripActive ? Colors.green : Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.home),
            onPressed: () {
              context.go('/student');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status Card
            Card(
              color: _isTripActive ? Colors.green.withOpacity(0.05) : null,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: (_isTripActive ? Colors.green : Colors.grey)
                            .withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isTripActive ? Iconsax.location : Iconsax.location_add,
                        size: 48,
                        color: _isTripActive ? Colors.green : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isTripActive ? 'Currently Tracking' : 'Not Tracking',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: _isTripActive
                                    ? Colors.green
                                    : AppColors.lightTextSecondary,
                              ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isTripActive
                          ? 'Students can see your live location'
                          : 'Start a trip to begin sharing location',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: _isTripActive ? 'End Trip' : 'Start Trip',
                      icon: _isTripActive ? Iconsax.stop : Iconsax.play,
                      onPressed: _toggleTrip,
                      // In a real app, uses a secondary button style for 'End Trip'
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Live Map tracking
            if (_isTripActive) ...[
              Text(
                'Live Tracking',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Container(
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: OSMFlutter(
                    controller: _mapController,
                    osmOption: const OSMOption(
                      userTrackingOption: UserTrackingOption(
                        enableTracking: true,
                        unFollowUser: false,
                      ),
                      zoomOption: ZoomOption(
                        initZoom: 15,
                        minZoomLevel: 3,
                        maxZoomLevel: 19,
                        stepZoom: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Route Info
            Text(
              'Assigned Route',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Card(
              child: ListTile(
                leading: Icon(Iconsax.routing, color: AppColors.primary),
                title: Text('R-102 (Campus to City)'),
                subtitle: Text('Departure: 08:30 AM'),
                trailing: Icon(Iconsax.arrow_right_3),
              ),
            ),
            const SizedBox(height: 24),

            // Messages / Announcements
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Messages',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  _buildMessageItem(
                    'Admin',
                    'Road block near Main Gate. Use alternative route.',
                    '10 mins ago',
                    isImportant: true,
                  ),
                  const Divider(),
                  _buildMessageItem(
                    'Admin',
                    'Please update your document by today.',
                    '2 hours ago',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageItem(String sender, String content, String time,
      {bool isImportant = false}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
            (isImportant ? Colors.red : AppColors.primary).withOpacity(0.1),
        child: Icon(
          isImportant ? Iconsax.danger : Iconsax.message,
          size: 18,
          color: isImportant ? Colors.red : AppColors.primary,
        ),
      ),
      title: Text(sender),
      subtitle: Text(content, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Text(time, style: Theme.of(context).textTheme.labelSmall),
    );
  }
}
