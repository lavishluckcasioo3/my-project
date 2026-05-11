import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/router_provider.dart';
import '../login/login_screen.dart';

class AutoDetectionScreen extends StatefulWidget {
  const AutoDetectionScreen({super.key});

  @override
  State<AutoDetectionScreen> createState() => _AutoDetectionScreenState();
}

class _AutoDetectionScreenState extends State<AutoDetectionScreen> {
  @override
  void initState() {
    super.initState();
    _startDetection();
  }

  Future<void> _startDetection() async {
    final routerProvider = Provider.of<RouterProvider>(context, listen: false);

    if (routerProvider.selectedBrand != null) {
      await routerProvider.detectIPForBrand(routerProvider.selectedBrand!);
    } else {
      await routerProvider.autoDetect();
    }

    if (!mounted) return;

    if (routerProvider.detectionStatus == DetectionStatus.detected) {
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<RouterProvider>(
        builder: (context, provider, _) {
          return Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animation / Icon
                FadeIn(
                  child: _buildStatusIcon(provider.detectionStatus),
                ),
                const SizedBox(height: 40),
                // Status Text
                FadeInUp(
                  child: Text(
                    _getStatusTitle(provider),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const SizedBox(height: 12),
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    _getStatusSubtitle(provider),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 16),
                // Detected IP
                if (provider.detectedIP != null)
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AppColors.accent.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        'IP: ${provider.detectedIP}',
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 40),
                // Retry button on failure
                if (provider.detectionStatus == DetectionStatus.failed) ...[
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        provider.resetDetection();
                        _startDetection();
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => _showManualIPDialog(context, provider),
                    child: const Text('Enter IP Manually'),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusIcon(DetectionStatus status) {
    switch (status) {
      case DetectionStatus.detecting:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent.withOpacity(0.1),
          ),
          child: const Center(
            child: SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
              ),
            ),
          ),
        );
      case DetectionStatus.detected:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accentGreen.withOpacity(0.1),
          ),
          child: const Icon(
            Icons.check_circle_rounded,
            size: 70,
            color: AppColors.accentGreen,
          ),
        );
      case DetectionStatus.failed:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accentRed.withOpacity(0.1),
          ),
          child: const Icon(
            Icons.error_outline_rounded,
            size: 70,
            color: AppColors.accentRed,
          ),
        );
      default:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent.withOpacity(0.1),
          ),
          child: const Icon(
            Icons.wifi_find_rounded,
            size: 60,
            color: AppColors.accent,
          ),
        );
    }
  }

  String _getStatusTitle(RouterProvider provider) {
    switch (provider.detectionStatus) {
      case DetectionStatus.detecting:
        return 'Scanning Network...';
      case DetectionStatus.detected:
        return 'Router Found!';
      case DetectionStatus.failed:
        return 'Detection Failed';
      default:
        return 'Ready to Scan';
    }
  }

  String _getStatusSubtitle(RouterProvider provider) {
    switch (provider.detectionStatus) {
      case DetectionStatus.detecting:
        return 'Looking for your router on the network';
      case DetectionStatus.detected:
        final brand = provider.selectedBrand?.name.toUpperCase() ?? 'Router';
        return '$brand detected at ${provider.detectedIP}';
      case DetectionStatus.failed:
        return provider.errorMessage ?? 'Could not find router on network';
      default:
        return 'Tap to start scanning';
    }
  }

  void _showManualIPDialog(BuildContext context, RouterProvider provider) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter Router IP'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: '192.168.1.1',
            prefixIcon: Icon(Icons.language_rounded),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                provider.setManualIP(controller.text.trim());
                Navigator.pop(ctx);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
            child: const Text('Connect'),
          ),
        ],
      ),
    );
  }
}
