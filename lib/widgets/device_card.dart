import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/connected_device_model.dart';

class DeviceCard extends StatelessWidget {
  final ConnectedDeviceModel device;
  final VoidCallback? onBlock;
  final VoidCallback? onTap;

  const DeviceCard({
    super.key,
    required this.device,
    this.onBlock,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Device Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getDeviceColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getDeviceIcon(),
                  color: _getDeviceColor(),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              // Device Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      device.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      device.ipAddress,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      device.formattedMAC,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                          ),
                    ),
                  ],
                ),
              ),
              // Status & Action
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Status Indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _getStatusColor(),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getStatusText(),
                          style: TextStyle(
                            fontSize: 10,
                            color: _getStatusColor(),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Block Button
                  if (onBlock != null && !device.isBlocked)
                    GestureDetector(
                      onTap: onBlock,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Block',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.accentRed,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getDeviceIcon() {
    switch (device.deviceType) {
      case DeviceType.phone:
        return Icons.phone_android_rounded;
      case DeviceType.laptop:
        return Icons.laptop_rounded;
      case DeviceType.tablet:
        return Icons.tablet_rounded;
      case DeviceType.tv:
        return Icons.tv_rounded;
      case DeviceType.iot:
        return Icons.devices_other_rounded;
      default:
        return Icons.devices_rounded;
    }
  }

  Color _getDeviceColor() {
    switch (device.status) {
      case DeviceStatus.online:
        return AppColors.accent;
      case DeviceStatus.blocked:
        return AppColors.accentRed;
      case DeviceStatus.offline:
        return AppColors.textGrey;
    }
  }

  Color _getStatusColor() {
    switch (device.status) {
      case DeviceStatus.online:
        return AppColors.accentGreen;
      case DeviceStatus.blocked:
        return AppColors.accentRed;
      case DeviceStatus.offline:
        return AppColors.textGrey;
    }
  }

  String _getStatusText() {
    switch (device.status) {
      case DeviceStatus.online:
        return 'Online';
      case DeviceStatus.blocked:
        return 'Blocked';
      case DeviceStatus.offline:
        return 'Offline';
    }
  }
}
