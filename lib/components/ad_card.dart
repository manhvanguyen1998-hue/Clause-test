import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

class AdCard extends StatelessWidget {
  const AdCard({
    super.key,
    this.title,
    this.extra,
    this.padding = const EdgeInsets.all(16),
    this.child,
  });

  final String? title;
  final Widget? extra;
  final EdgeInsetsGeometry padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(theme.radiusMd),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null || extra != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: colors.border)),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(theme.radiusMd),
                  topRight: Radius.circular(theme.radiusMd),
                ),
              ),
              child: Row(
                children: [
                  if (title != null)
                    Expanded(
                      child: Text(
                        title!,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.text,
                        ),
                      ),
                    ),
                  if (extra != null) extra!,
                ],
              ),
            ),
          if (child != null)
            Padding(
              padding: padding,
              child: child,
            ),
        ],
      ),
    );
  }
}





