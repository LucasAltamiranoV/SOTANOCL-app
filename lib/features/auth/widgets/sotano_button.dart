import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class SotanoButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool secondary;
  final bool hasArrow;
  final Widget? leadingIcon;

  const SotanoButton({
    super.key,
    required this.label,
    this.onPressed,
    this.secondary = false,
    this.hasArrow = false,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = GoogleFonts.hankenGrotesk(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 2.0,
    );
    const shape = RoundedRectangleBorder(borderRadius: BorderRadius.zero);

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leadingIcon != null) ...[
          leadingIcon!,
          const SizedBox(width: 10),
        ],
        Text(label, style: textStyle),
        if (hasArrow) ...[
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward, size: 14),
        ],
      ],
    );

    if (secondary) {
      return SizedBox(
        width: double.infinity,
        height: 52,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: onPressed != null
                  ? AppColors.starkWhite
                  : AppColors.outlineVariant,
              width: 1,
            ),
            shape: shape,
            foregroundColor: AppColors.starkWhite,
            backgroundColor: Colors.transparent,
          ),
          child: content,
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor:
              onPressed != null ? AppColors.starkWhite : AppColors.outlineVariant,
          foregroundColor: AppColors.inkBlack,
          shape: shape,
          disabledBackgroundColor: AppColors.outlineVariant,
          disabledForegroundColor: AppColors.outline,
        ),
        child: content,
      ),
    );
  }
}
