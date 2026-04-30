import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:iconsax/iconsax.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/animations/fade_animation.dart';
import '../../../../shared/widgets/primary_button.dart';

class StudentDashboard extends ConsumerStatefulWidget {
  const StudentDashboard({super.key});

  @override
  ConsumerState<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends ConsumerState<StudentDashboard> {
  late MapController _mapController;
  final GeoPoint _initialPosition =
      GeoPoint(latitude: 12.9716, longitude: 77.5946); // Bangalore

  bool _isMapReady = false;
  bool _shouldShowMap = false;

  late final OSMOption _mapOptions;

  @override
  void initState() {
    super.initState();
    _mapController = MapController(
      initPosition: _initialPosition,
    );

    _mapOptions = OSMOption(
      userTrackingOption: const UserTrackingOption(
        enableTracking: false,
        unFollowUser: false,
      ),
      zoomOption: const ZoomOption(
        initZoom: 14,
        minZoomLevel: 3,
        maxZoomLevel: 19,
        stepZoom: 1.0,
      ),
      staticPoints: [
        StaticPositionGeoPoint(
          "bus_42",
          const MarkerIcon(
            icon: Icon(
              Icons.directions_bus,
              color: AppColors.primary,
              size: 48,
            ),
          ),
          [_initialPosition],
        ),
      ],
    );

    // Delay map showing to avoid buffer issues during route transition
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          _shouldShowMap = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Bus'),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.setting_2),
            onPressed: () {
              // Show Role Selection Dialog
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Switch Role (Demo)'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Iconsax.user),
                        title: const Text('Student View'),
                        onTap: () => context.pop(),
                      ),
                      ListTile(
                        leading: const Icon(Iconsax.bus4),
                        title: const Text('Driver Mode'),
                        onTap: () {
                          context.pop();
                          context.push('/driver');
                        },
                      ),
                      ListTile(
                        leading: const Icon(Iconsax.setting_5),
                        title: const Text('Admin Console'),
                        onTap: () {
                          context.pop();
                          context.push('/admin');
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Native Map temporarily disabled to prevent Buffer crashes on 60/120Hz devices
          _shouldShowMap
              ? Positioned.fill(
                  child: OSMFlutter(
                    controller: _mapController,
                    osmOption: _mapOptions,
                    onMapIsReady: (isReady) {
                      if (isReady) {
                        setState(() {
                          _isMapReady = true;
                        });
                      }
                    },
                  ),
                )
              : Container(
                  color: AppColors.lightBackground,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),

          // Search / Status Bar
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: FadeInAnimation(
              delay: 200.ms,
              child: Card(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.directions_bus,
                          color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Bus 42 - On the way',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              'Next stop: Main Gate in 5 mins',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Live',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Bottom Sheet / Info Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: FadeInAnimation(
              delay: 400.ms,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 20,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Bus Details',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Full Route'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(context, Icons.route, 'Route',
                        'R-102 (Campus to City)'),
                    const SizedBox(height: 12),
                    _buildDetailRow(
                        context, Icons.person, 'Driver', 'John Doe'),
                    const SizedBox(height: 12),
                    _buildDetailRow(
                        context, Icons.call, 'Contact', '+91 9876543210'),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: 'Track Live Location',
                      icon: Icons.location_on,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Locating nearest bus...')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
      BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelSmall),
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }
}
