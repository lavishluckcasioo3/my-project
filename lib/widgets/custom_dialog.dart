import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class CustomDialog {
  static Future<bool?> showConfirmation(BuildContext context, {required String title, String? message, String confirmText = 'Confirm', String cancelText = 'Cancel', Color? confirmColor, IconData? icon}) {
    return showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: (confirmColor ?? AppColors.accent).withOpacity(0.1), shape: BoxShape.circle), child: Icon(icon, size: 32, color: confirmColor ?? AppColors.accent)), const SizedBox(height: 16)],
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
        if (message != null) ...[const SizedBox(height: 8), Text(message, style: TextStyle(fontSize: 14, color: Theme.of(ctx).textTheme.bodySmall?.color), textAlign: TextAlign.center)],
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(cancelText, style: const TextStyle(color: AppColors.textGrey))),
        ElevatedButton(onPressed: () => Navigator.pop(ctx, true), style: ElevatedButton.styleFrom(backgroundColor: confirmColor ?? AppColors.accent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: Text(confirmText)),
      ],
    ));
  }

  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Row(children: [const Icon(Icons.check_circle_rounded, color: AppColors.accentGreen), const SizedBox(width: 8), Text(message)]), backgroundColor: AppColors.darkCard));
  }

  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Row(children: [const Icon(Icons.error_rounded, color: AppColors.accentRed), const SizedBox(width: 8), Text(message)]), backgroundColor: AppColors.darkCard));
  }
}
