import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';

class AdminDashboard extends ConsumerStatefulWidget {
  const AdminDashboard({super.key});

  @override
  ConsumerState<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends ConsumerState<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Console'),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.logout),
            onPressed: () {
              ref.read(authServiceProvider).signOut();
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Buses', icon: Icon(Iconsax.bus4)),
            Tab(text: 'Routes', icon: Icon(Iconsax.routing)),
            Tab(text: 'Drivers', icon: Icon(Iconsax.user_tick)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBusesList(),
          _buildRoutesList(),
          _buildDriversList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Iconsax.add),
      ),
    );
  }

  Widget _buildBusesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Iconsax.bus4, size: 20)),
            title: Text('Bus #${index + 40}'),
            subtitle: const Text('Route: R-102 | Driver: John Doe'),
            trailing: const Icon(Iconsax.more, size: 20),
          ),
        );
      },
    );
  }

  Widget _buildRoutesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Iconsax.routing, size: 20)),
            title: Text('Route R-${index + 101}'),
            subtitle: const Text('5 stops | active'),
            trailing: const Icon(Iconsax.edit, size: 20),
          ),
        );
      },
    );
  }

  Widget _buildDriversList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Iconsax.user, size: 20)),
            title: Text('Driver ${index + 1}'),
            subtitle: const Text('License: JK-90234 | Status: Active'),
            trailing: const Icon(Iconsax.call, size: 20),
          ),
        );
      },
    );
  }
}
