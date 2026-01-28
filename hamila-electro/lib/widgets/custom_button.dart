import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';

enum ButtonType { primary, secondary, success, danger }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPrimary = type == ButtonType.primary;
    final bool isSecondary = type == ButtonType.secondary;
    final bool isSuccess = type == ButtonType.success;
    final bool isDanger = type == ButtonType.danger;
    final bool isDisabled = onPressed == null;

    Color getBackgroundColor() {
      if (isDisabled) return Colors.grey[300]!;
      if (isPrimary) return AppColors.primary;
      if (isSecondary) return AppColors.secondary;
      if (isSuccess) return AppColors.success;
      if (isDanger) return AppColors.error;
      return AppColors.primary;
    }

    Color getTextColor() {
      if (isDisabled) return Colors.grey[600]!;
      return Colors.white;
    }

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: getBackgroundColor(),
          foregroundColor: getTextColor(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: isDisabled
                ? BorderSide.none
                : isSecondary
                    ? const BorderSide(color: AppColors.secondary)
                    : BorderSide.none,
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                text,
                style: AppTextStyles.h2.copyWith(
                  color: getTextColor(),
                ),
              ),
      ),
    );
  }
}
