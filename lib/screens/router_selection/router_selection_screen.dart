import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../models/router_model.dart';
import '../../providers/router_provider.dart';
import '../../widgets/router_card.dart';
import '../detection/auto_detection_screen.dart';

class RouterSelectionScreen extends StatelessWidget {
  const RouterSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Title
              FadeInDown(
                child: Text(
                  AppStrings.selectRouter,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 8),
              FadeInDown(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  AppStrings.selectRouterDesc,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: 32),
              // Auto Detect Button
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AutoDetectionScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.wifi_find_rounded,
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
                                AppStrings.autoDetect,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Automatically find your router',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Manual Selection Label
              FadeInLeft(
                delay: const Duration(milliseconds: 400),
                child: Text(
                  AppStrings.manualSelect,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              // Router Brand Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                  children: [
                    _buildBrandCard(context, RouterBrand.huawei, 'Huawei', Icons.router, AppColors.huaweiRed, 0),
                    _buildBrandCard(context, RouterBrand.tplink, 'TP-Link', Icons.router, AppColors.tplinkGreen, 1),
                    _buildBrandCard(context, RouterBrand.fiberhome, 'FiberHome', Icons.router, AppColors.fiberhomeBlue, 2),
                    _buildBrandCard(context, RouterBrand.tenda, 'Tenda', Icons.router, AppColors.tendaBlue, 3),
                    _buildBrandCard(context, RouterBrand.zte, 'ZTE', Icons.router, AppColors.zteBlue, 4),
                    _buildBrandCard(context, RouterBrand.ptcl, 'PTCL', Icons.router, AppColors.ptclGreen, 5),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBrandCard(
    BuildContext context,
    RouterBrand brand,
    String name,
    IconData icon,
    Color color,
    int index,
  ) {
    return FadeInUp(
      delay: Duration(milliseconds: 500 + (index * 100)),
      child: GestureDetector(
        onTap: () {
          final routerProvider = Provider.of<RouterProvider>(context, listen: false);
          routerProvider.selectBrand(brand);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AutoDetectionScreen(),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.titleMedium?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
