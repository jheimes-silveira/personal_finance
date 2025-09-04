import 'package:flutter/material.dart';
import '../ds.dart';
import '../theme/ds_button_size.dart';

class DsSecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final DsButtonSize size;
  final IconData? icon;
  final bool fullWidth;

  const DsSecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.size = DsButtonSize.medium,
    this.icon,
    this.fullWidth = false,
  });

  const DsSecondaryButton.small({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
  }) : size = DsButtonSize.small;

  const DsSecondaryButton.large({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
  }) : size = DsButtonSize.large;

  @override
  Widget build(BuildContext context) {
    final ds = Ds.of(context);
    final colors = ds.theme.colors;
    final textTheme = ds.theme.textTheme;

    final buttonHeight = switch (size) {
      DsButtonSize.small => 32.0,
      DsButtonSize.medium => 40.0,
      DsButtonSize.large => 48.0,
    };

    final horizontalPadding = switch (size) {
      DsButtonSize.small => 16.0,
      DsButtonSize.medium => 24.0,
      DsButtonSize.large => 32.0,
    };

    final textStyle = switch (size) {
      DsButtonSize.small => textTheme.labelMedium,
      DsButtonSize.medium => textTheme.labelLarge,
      DsButtonSize.large => textTheme.titleMedium,
    };

    final iconSize = switch (size) {
      DsButtonSize.small => 16.0,
      DsButtonSize.medium => 20.0,
      DsButtonSize.large => 24.0,
    };

    final buttonStyle = OutlinedButton.styleFrom(
      foregroundColor: colors.primary,
      disabledForegroundColor: colors.textHint,
      side: BorderSide(color: colors.primary),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 0),
      minimumSize: Size(fullWidth ? double.infinity : 0, buttonHeight),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );

    Widget child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          )
        else if (icon != null)
          Icon(icon, size: iconSize, color: colors.primary),
        if ((icon != null || isLoading) && text.isNotEmpty) SizedBox(width: 8),
        if (text.isNotEmpty)
          Text(text, style: textStyle.copyWith(color: colors.primary)),
      ],
    );

    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: child,
    );
  }
}
