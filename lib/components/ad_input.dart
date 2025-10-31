import 'package:flutter/material.dart';
import '../theme/ad_theme.dart';

enum AdInputSize { small, medium, large }

class AdInput extends StatelessWidget {
  const AdInput({
    super.key,
    this.controller,
    this.hintText,
    this.prefix,
    this.suffix,
    this.size = AdInputSize.medium,
    this.obscureText = false,
    this.enabled = true,
    this.onChanged,
  });

  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefix;
  final Widget? suffix;
  final AdInputSize size;
  final bool obscureText;
  final bool enabled;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = AdTheme.of(context);
    final colors = theme.colors;

    final EdgeInsetsGeometry contentPadding;
    final double fontSize;
    final double height;
    switch (size) {
      case AdInputSize.small:
        contentPadding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6);
        fontSize = 12;
        height = 28;
        break;
      case AdInputSize.medium:
        contentPadding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
        fontSize = 14;
        height = 32;
        break;
      case AdInputSize.large:
        contentPadding = const EdgeInsets.symmetric(horizontal: 14, vertical: 10);
        fontSize = 16;
        height = 40;
        break;
    }

    final border = OutlineInputBorder(
      borderSide: BorderSide(color: colors.border),
      borderRadius: BorderRadius.circular(theme.radiusSm),
    );

    final focusedBorder = OutlineInputBorder(
      borderSide: BorderSide(color: colors.primary, width: 1.5),
      borderRadius: BorderRadius.circular(theme.radiusSm),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: height),
      child: TextField(
        enabled: enabled,
        controller: controller,
        obscureText: obscureText,
        onChanged: onChanged,
        decoration: InputDecoration(
          isDense: true,
          hintText: hintText,
          prefixIcon: prefix == null ? null : Padding(padding: const EdgeInsets.only(left: 8, right: 4), child: prefix),
          prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          suffixIcon: suffix == null ? null : Padding(padding: const EdgeInsets.only(left: 4, right: 8), child: suffix),
          suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          contentPadding: contentPadding,
          border: border,
          enabledBorder: border,
          focusedBorder: focusedBorder,
          disabledBorder: border.copyWith(borderSide: BorderSide(color: colors.border.withOpacity(0.6))),
          fillColor: colors.surface,
          filled: true,
        ),
        style: TextStyle(fontSize: fontSize, color: colors.text),
        cursorColor: colors.primary,
      ),
    );
  }
}





