import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/connected_device_model.dart';

class DeviceCard extends StatelessWidget {
  final ConnectedDeviceModel device;
  final VoidCallback? onBlock;
  final VoidCallback? onTap;

  const DeviceCard({super.key, required this.device, this.onBlock, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: _getColor().withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(_getIcon(), color: _getColor(), size: 24)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(device.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(device.ipAddress, style: Theme.of(context).textTheme.bodySmall),
          Text(device.formattedMAC, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11)),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: _statusColor().withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: _statusColor())), const SizedBox(width: 4), Text(_statusText(), style: TextStyle(fontSize: 10, color: _statusColor(), fontWeight: FontWeight.w500))])),
          if (onBlock != null && !device.isBlocked) ...[const SizedBox(height: 8), GestureDetector(onTap: onBlock, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: AppColors.accentRed.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: const Text('Block', style: TextStyle(fontSize: 11, color: AppColors.accentRed, fontWeight: FontWeight.w600))))],
        ]),
      ]))),
    );
  }

  IconData _getIcon() { switch (device.deviceType) { case DeviceType.phone: return Icons.phone_android_rounded; case DeviceType.laptop: return Icons.laptop_rounded; case DeviceType.tablet: return Icons.tablet_rounded; case DeviceType.tv: return Icons.tv_rounded; default: return Icons.devices_rounded; } }
  Color _getColor() { switch (device.status) { case DeviceStatus.online: return AppColors.accent; case DeviceStatus.blocked: return AppColors.accentRed; case DeviceStatus.offline: return AppColors.textGrey; } }
  Color _statusColor() { switch (device.status) { case DeviceStatus.online: return AppColors.accentGreen; case DeviceStatus.blocked: return AppColors.accentRed; case DeviceStatus.offline: return AppColors.textGrey; } }
  String _statusText() { switch (device.status) { case DeviceStatus.online: return 'Online'; case DeviceStatus.blocked: return 'Blocked'; case DeviceStatus.offline: return 'Offline'; } }
}
