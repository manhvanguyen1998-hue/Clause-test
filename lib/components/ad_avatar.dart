import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

class AdAvatar extends StatelessWidget {
  const AdAvatar({
    super.key,
    this.size = 32,
    this.imageUrl,
    this.backgroundColor,
    this.foregroundColor,
    this.initials,
    this.child,
  });

  final double size;
  final String? imageUrl;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? initials;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;

    final Color bg = backgroundColor ?? colors.primaryPalette[2]!;
    final Color fg = foregroundColor ?? colors.primaryPalette[8]!;

    Widget content;
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      content = ClipOval(
        child: Image.network(imageUrl!, width: size, height: size, fit: BoxFit.cover),
      );
    } else if (child != null) {
      content = Center(child: child);
    } else {
      final String display = (initials ?? '').trim();
      content = Center(
        child: Text(
          display.isEmpty ? '?' : display.toUpperCase(),
          style: TextStyle(
            color: fg,
            fontWeight: FontWeight.w600,
            fontSize: size * 0.45,
          ),
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: imageUrl == null ? bg : null,
        shape: BoxShape.circle,
      ),
      child: content,
    );
  }
}





