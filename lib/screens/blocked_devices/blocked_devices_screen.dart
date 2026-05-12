import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/device_provider.dart';
import '../../providers/router_provider.dart';

class BlockedDevicesScreen extends StatelessWidget {
  const BlockedDevicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.blockedDevices), leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context))),
      body: Consumer<DeviceProvider>(builder: (context, provider, _) {
        final blocked = provider.blockedDevices;
        if (blocked.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.block_rounded, size: 64, color: AppColors.textGrey.withOpacity(0.5)), const SizedBox(height: 16), Text('No blocked devices', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textGrey))]));
        return ListView.builder(padding: const EdgeInsets.all(16), itemCount: blocked.length, itemBuilder: (context, i) {
          final device = blocked[i];
          return Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.accentRed.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.block_rounded, color: AppColors.accentRed)),
            title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('MAC: ${device.formattedMAC}\nIP: ${device.ipAddress}'),
            trailing: TextButton(onPressed: () async {
              final auth = Provider.of<AuthProvider>(context, listen: false);
              final router = Provider.of<RouterProvider>(context, listen: false);
              await provider.unblockDevice(device: device, brand: router.currentRouter!.brand, session: auth.session!);
            }, child: const Text('Unblock', style: TextStyle(color: AppColors.accentGreen))),
          ));
        });
      }),
    );
  }
}
