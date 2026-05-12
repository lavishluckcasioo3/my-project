import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});
  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _macFilter = false;
  bool _firewall = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.security), leading: IconButton(icon: const Icon(Icons.arrow_back_ios_rounded), onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _toggleTile(Icons.filter_list_rounded, AppStrings.macFiltering, 'Control device access', _macFilter, AppColors.accent, (v) => setState(() => _macFilter = v)),
        const SizedBox(height: 16),
        _toggleTile(Icons.shield_rounded, AppStrings.firewallSettings, 'Enable protection', _firewall, AppColors.accentGreen, (v) => setState(() => _firewall = v)),
        const SizedBox(height: 16),
        Card(child: ListTile(contentPadding: const EdgeInsets.all(16), leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.accentOrange.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.swap_horiz_rounded, color: AppColors.accentOrange)), title: const Text(AppStrings.portForwarding, style: TextStyle(fontWeight: FontWeight.w600)), subtitle: const Text('Manage port rules'), trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16))),
        const SizedBox(height: 32),
        Text('Security Tips', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        _tip('Use WPA3 if available'), _tip('Change default admin password'), _tip('Keep firmware updated'), _tip('Disable WPS'), _tip('Use strong WiFi password (12+ chars)'),
      ])),
    );
  }

  Widget _toggleTile(IconData icon, String title, String sub, bool val, Color color, ValueChanged<bool> onChanged) => Card(child: ListTile(contentPadding: const EdgeInsets.all(16), leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(sub), trailing: Switch(value: val, onChanged: onChanged, activeColor: AppColors.accent)));

  Widget _tip(String t) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(children: [const Icon(Icons.check_circle_rounded, color: AppColors.accentGreen, size: 18), const SizedBox(width: 8), Expanded(child: Text(t))]));
}
