import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/router_provider.dart';

class RouterSettingsScreen extends StatelessWidget {
  const RouterSettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final router = Provider.of<RouterProvider>(context).currentRouter;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.routerSettings), leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Router Information', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          _row(context, 'Brand', router?.brandDisplayName ?? 'N/A'),
          _row(context, 'IP Address', router?.ipAddress ?? 'N/A'),
          _row(context, 'Model', router?.modelName ?? 'N/A'),
          _row(context, 'Firmware', router?.firmwareVersion ?? 'N/A'),
          _row(context, 'Uptime', router?.uptimeFormatted ?? 'N/A'),
        ])),
        const SizedBox(height: 24),
        _actionTile(context, Icons.restart_alt_rounded, 'Reboot Router', 'Restart your router', AppColors.accentOrange, () => _showReboot(context)),
        const SizedBox(height: 12),
        _actionTile(context, Icons.update_rounded, 'Check Firmware', 'Check for updates', AppColors.accent, () {}),
      ])),
    );
  }

  Widget _row(BuildContext c, String l, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: Theme.of(c).textTheme.bodySmall), Text(v, style: Theme.of(c).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500))]));

  Widget _actionTile(BuildContext c, IconData icon, String title, String sub, Color color, VoidCallback onTap) => Card(child: ListTile(contentPadding: const EdgeInsets.all(16), leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(sub), trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16), onTap: onTap));

  void _showReboot(BuildContext context) {
    showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('Reboot Router'), content: const Text(AppStrings.rebootConfirm), actions: [
      TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(AppStrings.cancel)),
      ElevatedButton(onPressed: () { Navigator.pop(ctx); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text(AppStrings.rebooting))); }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentRed), child: const Text('Reboot')),
    ]));
  }
}
