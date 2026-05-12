import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;
  final Color? backgroundColor;

  const CustomButton({super.key, required this.text, this.onPressed, this.isLoading = false, this.isOutlined = false, this.icon, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return SizedBox(width: double.infinity, height: 56, child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(side: BorderSide(color: backgroundColor ?? AppColors.accent), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        child: _buildChild(backgroundColor ?? AppColors.accent),
      ));
    }
    return SizedBox(width: double.infinity, height: 56, child: ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(backgroundColor: backgroundColor ?? AppColors.accent, foregroundColor: AppColors.darkBackground, disabledBackgroundColor: (backgroundColor ?? AppColors.accent).withOpacity(0.5), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      child: _buildChild(AppColors.darkBackground),
    ));
  }

  Widget _buildChild(Color color) {
    if (isLoading) return SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5, valueColor: AlwaysStoppedAnimation<Color>(color)));
    if (icon != null) return Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 20), const SizedBox(width: 8), Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))]);
    return Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600));
  }
}
