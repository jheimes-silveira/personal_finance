import 'package:flutter/material.dart';
import '../ds.dart';
import '../theme/ds_button_size.dart';

class DsLinkButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final DsButtonSize size;
  final IconData? icon;
  final bool fullWidth;

  const DsLinkButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.size = DsButtonSize.medium,
    this.icon,
    this.fullWidth = false,
  });

  const DsLinkButton.small({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
  }) : size = DsButtonSize.small;

  const DsLinkButton.large({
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
          Text(
            text,
            style: textStyle.copyWith(
              color: colors.primary,
              decoration: TextDecoration.underline,
            ),
          ),
      ],
    );

    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(
        foregroundColor: colors.primary,
        disabledForegroundColor: colors.textHint,
        padding: EdgeInsets.zero,
        minimumSize: Size(fullWidth ? double.infinity : 0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: child,
    );
  }
}
