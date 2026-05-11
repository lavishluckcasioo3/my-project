import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _macFilterEnabled = false;
  bool _firewallEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.security),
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
            // MAC Filtering
            _buildToggleTile(
              icon: Icons.filter_list_rounded,
              title: AppStrings.macFiltering,
              subtitle: 'Control which devices can connect',
              value: _macFilterEnabled,
              color: AppColors.accent,
              onChanged: (val) => setState(() => _macFilterEnabled = val),
            ),
            const SizedBox(height: 16),
            // Firewall
            _buildToggleTile(
              icon: Icons.shield_rounded,
              title: AppStrings.firewallSettings,
              subtitle: 'Enable firewall protection',
              value: _firewallEnabled,
              color: AppColors.accentGreen,
              onChanged: (val) => setState(() => _firewallEnabled = val),
            ),
            const SizedBox(height: 16),
            // Port Forwarding
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.accentOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.swap_horiz_rounded,
                    color: AppColors.accentOrange,
                  ),
                ),
                title: const Text(
                  AppStrings.portForwarding,
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Manage port forwarding rules'),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 32),
            // Security Tips
            Text(
              'Security Tips',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            _buildTip('Use WPA3 encryption if available'),
            _buildTip('Change default admin password'),
            _buildTip('Keep firmware updated'),
            _buildTip('Disable WPS for better security'),
            _buildTip('Use a strong WiFi password (12+ chars)'),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Color color,
    required ValueChanged<bool> onChanged,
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
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.accent,
        ),
      ),
    );
  }

  Widget _buildTip(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_rounded, color: AppColors.accentGreen, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(tip, style: Theme.of(context).textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
