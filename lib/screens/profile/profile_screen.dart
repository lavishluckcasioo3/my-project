import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';
import '../router_selection/router_selection_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // User Avatar
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withOpacity(0.1),
              ),
              child: const Icon(
                Icons.admin_panel_settings_rounded,
                size: 40,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              auth.session?.username ?? 'Admin',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Text(
              auth.session?.routerIP ?? '',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 32),
            // Settings
            _buildSettingsTile(
              context,
              icon: Icons.dark_mode_rounded,
              title: AppStrings.darkMode,
              trailing: Switch(
                value: settings.isDarkMode,
                onChanged: (_) => settings.toggleDarkMode(),
                activeColor: AppColors.accent,
              ),
            ),
            _buildSettingsTile(
              context,
              icon: Icons.notifications_rounded,
              title: AppStrings.notifications,
              trailing: Switch(
                value: settings.notificationsEnabled,
                onChanged: (_) => settings.toggleNotifications(),
                activeColor: AppColors.accent,
              ),
            ),
            _buildSettingsTile(
              context,
              icon: Icons.language_rounded,
              title: AppStrings.language,
              trailing: const Text('English'),
              onTap: () {},
            ),
            _buildSettingsTile(
              context,
              icon: Icons.info_outline_rounded,
              title: AppStrings.about,
              trailing: Text('v${AppStrings.appVersion}'),
              onTap: () {},
            ),
            const SizedBox(height: 32),
            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showLogoutDialog(context, auth),
                icon: const Icon(Icons.logout_rounded, color: AppColors.accentRed),
                label: const Text(
                  AppStrings.logout,
                  style: TextStyle(color: AppColors.accentRed),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.accentRed),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.accent),
        title: Text(title),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text(AppStrings.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await auth.logout();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RouterSelectionScreen(),
                  ),
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentRed,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
