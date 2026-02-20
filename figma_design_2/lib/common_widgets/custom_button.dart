
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';


class CustomButton extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  final Color? backgroundColor;
  final double? width;
  final Color? textColor;
  final Color? borderColor;
  final Widget? prefix;
  final Widget? suffix;
  final double? elevation; // Added elevation parameter
  final double? borderRadius; // Added for customization
  final double? fontSize; // Added for customization

  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.prefix,
    this.suffix,
    this.width,
    this.elevation,
    this.borderRadius,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: elevation ?? 2,
      borderRadius: BorderRadius.circular(borderRadius ?? 50),
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius ?? 50),
        child: Ink(
          width: width ?? 350,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.buttonColor,
            border: Border.all(
              color: borderColor ?? AppColors.buttonColor,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(borderRadius ?? 50),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (prefix != null) ...[
                prefix!,
                const SizedBox(width: 8),
              ],
              Text(
                title,
                style: TextStyle(
                  color: textColor ?? Colors.white,
                  fontSize: fontSize ?? 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (suffix != null) ...[
                const SizedBox(width: 8),
                suffix!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
