import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/router_provider.dart';

class RouterSettingsScreen extends StatelessWidget {
  const RouterSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final router = Provider.of<RouterProvider>(context);
    final currentRouter = router.currentRouter;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.routerSettings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Router Info Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Router Information',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _buildRow(context, 'Brand', currentRouter?.brandDisplayName ?? 'N/A'),
                  _buildRow(context, 'IP Address', currentRouter?.ipAddress ?? 'N/A'),
                  _buildRow(context, 'Model', currentRouter?.modelName ?? 'N/A'),
                  _buildRow(context, 'Firmware', currentRouter?.firmwareVersion ?? 'N/A'),
                  _buildRow(context, 'MAC Address', currentRouter?.macAddress ?? 'N/A'),
                  _buildRow(context, 'WAN IP', currentRouter?.wanIP ?? 'N/A'),
                  _buildRow(context, 'Uptime', currentRouter?.uptimeFormatted ?? 'N/A'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Actions
            _buildActionTile(
              context,
              icon: Icons.restart_alt_rounded,
              title: 'Reboot Router',
              subtitle: 'Restart your router',
              color: AppColors.accentOrange,
              onTap: () => _showRebootDialog(context),
            ),
            const SizedBox(height: 12),
            _buildActionTile(
              context,
              icon: Icons.update_rounded,
              title: 'Check Firmware',
              subtitle: 'Check for firmware updates',
              color: AppColors.accent,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildActionTile(
              context,
              icon: Icons.backup_rounded,
              title: 'Backup Settings',
              subtitle: 'Save current router configuration',
              color: AppColors.accentGreen,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showRebootDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reboot Router'),
        content: const Text(AppStrings.rebootConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(AppStrings.rebooting)),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentRed),
            child: const Text('Reboot'),
          ),
        ],
      ),
    );
  }
}
