import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../models/connected_device_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/device_provider.dart';
import '../../providers/router_provider.dart';

class BlockedDevicesScreen extends StatelessWidget {
  const BlockedDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.blockedDevices),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<DeviceProvider>(
        builder: (context, provider, _) {
          final blockedDevices = provider.blockedDevices;

          if (blockedDevices.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.block_rounded,
                    size: 64,
                    color: AppColors.textGrey.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No blocked devices',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textGrey,
                        ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: blockedDevices.length,
            itemBuilder: (context, index) {
              final device = blockedDevices[index];
              return FadeInUp(
                delay: Duration(milliseconds: index * 80),
                child: Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.accentRed.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.block_rounded,
                        color: AppColors.accentRed,
                      ),
                    ),
                    title: Text(
                      device.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('MAC: ${device.formattedMAC}'),
                        Text('IP: ${device.ipAddress}'),
                      ],
                    ),
                    trailing: TextButton(
                      onPressed: () => _unblockDevice(context, device),
                      child: const Text(
                        'Unblock',
                        style: TextStyle(color: AppColors.accentGreen),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _unblockDevice(BuildContext context, ConnectedDeviceModel device) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Unblock Device'),
        content: Text('Unblock "${device.name}"?'),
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

              await deviceProvider.unblockDevice(
                device: device,
                brand: router.currentRouter!.brand,
                session: auth.session!,
              );
            },
            child: const Text('Unblock'),
          ),
        ],
      ),
    );
  }
}
