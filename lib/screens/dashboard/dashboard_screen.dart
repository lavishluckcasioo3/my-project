import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/router_provider.dart';
import '../../providers/device_provider.dart';
import '../../widgets/dashboard_tile.dart';
import '../connected_devices/connected_devices_screen.dart';
import '../blocked_devices/blocked_devices_screen.dart';
import '../wifi_settings/wifi_settings_screen.dart';
import '../router_settings/router_settings_screen.dart';
import '../security/security_screen.dart';
import '../profile/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final routerProvider = Provider.of<RouterProvider>(context, listen: false);
    final deviceProvider = Provider.of<DeviceProvider>(context, listen: false);

    if (authProvider.session != null && routerProvider.currentRouter != null) {
      await deviceProvider.fetchDevices(
        brand: routerProvider.currentRouter!.brand,
        session: authProvider.session!,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        color: AppColors.accent,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Router Info Card
              FadeInDown(child: _buildRouterInfoCard()),
              const SizedBox(height: 24),
              // Quick Stats
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: _buildQuickStats(),
              ),
              const SizedBox(height: 24),
              // Menu Grid
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 16),
              _buildMenuGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRouterInfoCard() {
    final routerProvider = Provider.of<RouterProvider>(context);
    final router = routerProvider.currentRouter;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.router_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      router?.brandDisplayName ?? 'Router',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      router?.ipAddress ?? '',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentGreen,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'Online',
                      style: TextStyle(
                        color: AppColors.accentGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    final deviceProvider = Provider.of<DeviceProvider>(context);

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Devices',
            '${deviceProvider.onlineCount}',
            Icons.devices_rounded,
            AppColors.accent,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Blocked',
            '${deviceProvider.blockedCount}',
            Icons.block_rounded,
            AppColors.accentOrange,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Total',
            '${deviceProvider.totalDevices}',
            Icons.analytics_rounded,
            AppColors.accentGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuGrid() {
    final tiles = [
      DashboardTileData(
        title: 'Connected\nDevices',
        icon: Icons.devices_rounded,
        color: AppColors.accent,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ConnectedDevicesScreen()),
        ),
      ),
      DashboardTileData(
        title: 'Blocked\nDevices',
        icon: Icons.block_rounded,
        color: AppColors.accentOrange,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BlockedDevicesScreen()),
        ),
      ),
      DashboardTileData(
        title: 'WiFi\nSettings',
        icon: Icons.wifi_rounded,
        color: AppColors.accentGreen,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WifiSettingsScreen()),
        ),
      ),
      DashboardTileData(
        title: 'Router\nSettings',
        icon: Icons.settings_rounded,
        color: AppColors.primaryLight,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RouterSettingsScreen()),
        ),
      ),
      DashboardTileData(
        title: 'Security',
        icon: Icons.security_rounded,
        color: AppColors.accentRed,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SecurityScreen()),
        ),
      ),
      DashboardTileData(
        title: 'Reboot\nRouter',
        icon: Icons.restart_alt_rounded,
        color: AppColors.warning,
        onTap: () => _showRebootDialog(),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: tiles.length,
      itemBuilder: (context, index) {
        return FadeInUp(
          delay: Duration(milliseconds: 300 + (index * 100)),
          child: DashboardTile(data: tiles[index]),
        );
      },
    );
  }

  void _showRebootDialog() {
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
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentRed,
            ),
            child: const Text('Reboot'),
          ),
        ],
      ),
    );
  }
}
