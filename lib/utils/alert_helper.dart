import 'package:flutter/material.dart';
import '../widgets/custom_alert_dialog.dart';

class AlertHelper {
  static void showSuccess({
    required BuildContext context,
    required String title,
    required String message,
    String? actionText,
    VoidCallback? onAction,
  }) {
    showCustomAlert(
      context: context,
      title: title,
      message: message,
      actionText: actionText,
      onAction: onAction,
      isSuccess: true,
    );
  }

  static void showError({
    required BuildContext context,
    required String title,
    required String message,
    String? actionText,
    VoidCallback? onAction,
  }) {
    showCustomAlert(
      context: context,
      title: title,
      message: message,
      actionText: actionText,
      onAction: onAction,
      isSuccess: false,
    );
  }

  static void showInfo({
    required BuildContext context,
    required String title,
    required String message,
    String? actionText,
    VoidCallback? onAction,
  }) {
    showCustomAlert(
      context: context,
      title: title,
      message: message,
      actionText: actionText,
      onAction: onAction,
      isSuccess: true,
    );
  }
}