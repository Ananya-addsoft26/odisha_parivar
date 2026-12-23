import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

/// Centralized dialog and snackbar helpers built on GetX overlays.
class DialogService {
  DialogService._();

  /// Shows a themed snackbar notification.
  static void showSnackbar({
    required String title,
    required String message,
    bool isError = false,
  }) {
    if (Get.testMode) return;
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      backgroundColor: isError ? AppColors.error : AppColors.primaryMaroon,
      colorText: AppColors.textOnDark,
      icon: Icon(
        isError ? Icons.error_outline_rounded : Icons.check_circle_outline,
        color: AppColors.textOnDark,
      ),
      duration: const Duration(seconds: 3),
    );
  }

  /// Shows an informational modal dialog with a single dismissal action.
  static Future<void> showInfoDialog({
    required String title,
    required String message,
    String buttonText = 'OK',
  }) async {
    await Get.dialog<void>(
      AlertDialog(
        backgroundColor: AppColors.cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.warmBorder),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: AppColors.textSecondary,
            height: 1.45,
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Get.back<void>(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }
}
