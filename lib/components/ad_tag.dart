import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

enum AdTagStatus { defaultStatus, success, warning, error }

class AdTag extends StatelessWidget {
  const AdTag({
    super.key,
    required this.label,
    this.status = AdTagStatus.defaultStatus,
    this.color,
    this.icon,
  });

  final String label;
  final AdTagStatus status;
  final Color? color;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;

    Color resolvedColor;
    Color background;
    switch (status) {
      case AdTagStatus.success:
        resolvedColor = colors.success;
        background = colors.successPalette[1]!;
        break;
      case AdTagStatus.warning:
        resolvedColor = colors.warning;
        background = colors.warningPalette[1]!;
        break;
      case AdTagStatus.error:
        resolvedColor = colors.error;
        background = colors.errorPalette[1]!;
        break;
      case AdTagStatus.defaultStatus:
        resolvedColor = colors.primary;
        background = colors.primaryPalette[1]!;
        break;
    }

    if (color != null) {
      resolvedColor = color!;
      background = color!.withOpacity(0.12);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(theme.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            IconTheme(data: IconThemeData(size: 14, color: resolvedColor), child: icon!),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(fontSize: 12, color: resolvedColor, height: 1.4),
          ),
        ],
      ),
    );
  }
}





