import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

class AdBadge extends StatelessWidget {
  const AdBadge({
    super.key,
    required this.child,
    this.count,
    this.showDot = false,
    this.max = 99,
    this.color,
    this.offset = const Offset(0, 0),
  });

  final Widget child;
  final int? count;
  final bool showDot;
  final int max;
  final Color? color;
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;
    final Color bg = color ?? colors.error;

    Widget? badge;
    if (showDot) {
      badge = Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      );
    } else if (count != null) {
      final String text = count! > max ? '$max+' : count!.toString();
      badge = Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.3),
        ),
      );
    }

    if (badge == null) return child;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: -6 + offset.dx,
          top: -6 + offset.dy,
          child: badge,
        ),
      ],
    );
  }
}





