import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:go_router/go_router.dart';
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
            icon: const Icon(Iconsax.home),
            onPressed: () {
              context.go('/student');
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
        onPressed: () => _showAddDialog(),
        child: const Icon(Iconsax.add),
      ),
    );
  }

  void _showAddDialog() {
    final index = _tabController.index;
    if (index == 0) {
      _showAddBusDialog();
    } else if (index == 1) {
      _showAddRouteDialog();
    } else {
      _showAddDriverDialog();
    }
  }

  void _showAddBusDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Bus'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextField(
                decoration: InputDecoration(labelText: 'Bus Number')),
            const TextField(
                decoration: InputDecoration(labelText: 'Plate Number')),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Assign Route'),
              items: const [
                DropdownMenuItem(value: 'R1', child: Text('Route R-101')),
                DropdownMenuItem(value: 'R2', child: Text('Route R-102')),
              ],
              onChanged: (v) {},
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Add Bus')),
        ],
      ),
    );
  }

  void _showAddRouteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Route'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Route Name')),
            TextField(decoration: InputDecoration(labelText: 'Start Point')),
            TextField(decoration: InputDecoration(labelText: 'End Point')),
            TextField(decoration: InputDecoration(labelText: 'Total Stops')),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Add Route')),
        ],
      ),
    );
  }

  void _showAddDriverDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Driver/Admin'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextField(
                decoration: InputDecoration(labelText: 'Full Name')),
            const TextField(
                decoration: InputDecoration(labelText: 'Phone Number')),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Role'),
              initialValue: 'driver',
              items: const [
                DropdownMenuItem(value: 'driver', child: Text('Driver')),
                DropdownMenuItem(value: 'admin', child: Text('Admin')),
              ],
              onChanged: (v) {},
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Add User')),
        ],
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
            trailing: IconButton(
              icon: const Icon(Iconsax.more, size: 20),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Details for Bus #${index + 40}')),
                );
              },
            ),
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
            trailing: IconButton(
              icon: const Icon(Iconsax.edit, size: 20),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Editing Route R-${index + 101}')),
                );
              },
            ),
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
            trailing: IconButton(
              icon: const Icon(Iconsax.call, size: 20),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Dialing driver...')),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
