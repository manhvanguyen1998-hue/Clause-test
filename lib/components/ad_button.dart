import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

enum AdButtonType { primary, defaultType, link, text }
enum AdButtonSize { small, medium, large }

class AdButton extends StatelessWidget {
  const AdButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.type = AdButtonType.defaultType,
    this.size = AdButtonSize.medium,
    this.block = false,
    this.disabled = false,
    this.icon,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final AdButtonType type;
  final AdButtonSize size;
  final bool block;
  final bool disabled;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;

    final bool isEnabled = !disabled && onPressed != null;

    final EdgeInsetsGeometry padding;
    final double fontSize;
    final double height;

    switch (size) {
      case AdButtonSize.small:
        padding = const EdgeInsets.symmetric(horizontal: 12);
        fontSize = 12;
        height = 28;
        break;
      case AdButtonSize.medium:
        padding = const EdgeInsets.symmetric(horizontal: 16);
        fontSize = 14;
        height = 32;
        break;
      case AdButtonSize.large:
        padding = const EdgeInsets.symmetric(horizontal: 20);
        fontSize = 16;
        height = 40;
        break;
    }

    ButtonStyle styleForType() {
      final baseShape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.radiusSm),
        side: BorderSide(color: colors.border),
      );

      switch (type) {
        case AdButtonType.primary:
          return ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(block ? double.infinity : 0, height)),
            padding: WidgetStatePropertyAll(padding),
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (!isEnabled) return colors.primary.withOpacity(0.3);
              if (states.contains(WidgetState.pressed)) return colors.primaryPalette[7];
              return colors.primary;
            }),
            foregroundColor: WidgetStatePropertyAll(colors.onPrimary),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(theme.radiusSm)),
            ),
            overlayColor: WidgetStatePropertyAll(colors.onPrimary.withOpacity(0.06)),
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500)),
            elevation: const WidgetStatePropertyAll(0),
          );
        case AdButtonType.defaultType:
          return ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(block ? double.infinity : 0, height)),
            padding: WidgetStatePropertyAll(padding),
            backgroundColor: WidgetStatePropertyAll(colors.surface),
            foregroundColor: WidgetStatePropertyAll(colors.text),
            shape: WidgetStatePropertyAll(baseShape),
            overlayColor: WidgetStatePropertyAll(colors.primary.withOpacity(0.06)),
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500)),
            elevation: const WidgetStatePropertyAll(0),
          );
        case AdButtonType.link:
          return ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(block ? double.infinity : 0, height)),
            padding: WidgetStatePropertyAll(padding),
            backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
            foregroundColor: WidgetStatePropertyAll(colors.link),
            overlayColor: WidgetStatePropertyAll(colors.link.withOpacity(0.06)),
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500)),
            elevation: const WidgetStatePropertyAll(0),
          );
        case AdButtonType.text:
          return ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(block ? double.infinity : 0, height)),
            padding: WidgetStatePropertyAll(padding),
            backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
            foregroundColor: WidgetStatePropertyAll(colors.text),
            overlayColor: WidgetStatePropertyAll(colors.primary.withOpacity(0.06)),
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: fontSize, fontWeight: FontWeight.w400)),
            elevation: const WidgetStatePropertyAll(0),
          );
      }
    }

    final buttonChild = icon == null
        ? child
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon!,
              const SizedBox(width: 8),
              Flexible(child: child),
            ],
          );

    final style = styleForType();

    if (type == AdButtonType.primary) {
      return ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: style,
        child: buttonChild,
      );
    }

    if (type == AdButtonType.link || type == AdButtonType.text) {
      return TextButton(
        onPressed: isEnabled ? onPressed : null,
        style: style,
        child: buttonChild,
      );
    }

    return OutlinedButton(
      onPressed: isEnabled ? onPressed : null,
      style: style,
      child: buttonChild,
    );
  }
}




