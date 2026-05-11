import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../models/connected_device_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/device_provider.dart';
import '../../providers/router_provider.dart';
import '../../widgets/device_card.dart';

class ConnectedDevicesScreen extends StatefulWidget {
  const ConnectedDevicesScreen({super.key});

  @override
  State<ConnectedDevicesScreen> createState() => _ConnectedDevicesScreenState();
}

class _ConnectedDevicesScreenState extends State<ConnectedDevicesScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.connectedDevices),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refreshDevices,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search devices...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          // Device List
          Expanded(
            child: Consumer<DeviceProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accent,
                    ),
                  );
                }

                final devices = _searchQuery.isEmpty
                    ? provider.onlineDevices
                    : provider.searchDevices(_searchQuery);

                if (devices.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.devices_rounded,
                          size: 64,
                          color: AppColors.textGrey.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.noDevices,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.textGrey,
                              ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: devices.length,
                  itemBuilder: (context, index) {
                    return FadeInUp(
                      delay: Duration(milliseconds: index * 80),
                      child: DeviceCard(
                        device: devices[index],
                        onBlock: () => _blockDevice(devices[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshDevices() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final router = Provider.of<RouterProvider>(context, listen: false);
    final devices = Provider.of<DeviceProvider>(context, listen: false);

    if (auth.session != null && router.currentRouter != null) {
      await devices.fetchDevices(
        brand: router.currentRouter!.brand,
        session: auth.session!,
      );
    }
  }

  void _blockDevice(ConnectedDeviceModel device) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Block Device'),
        content: Text('Block "${device.name}" (${device.macAddress})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final auth = Provider.of<AuthProvider>(context, listen: false);
              final router = Provider.of<RouterProvider>(context, listen: false);
              final deviceProvider = Provider.of<DeviceProvider>(context, listen: false);

              await deviceProvider.blockDevice(
                device: device,
                brand: router.currentRouter!.brand,
                session: auth.session!,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentRed,
            ),
            child: const Text('Block'),
          ),
        ],
      ),
    );
  }
}
