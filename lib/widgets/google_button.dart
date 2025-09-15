import 'package:flutter/material.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback onPressed;

  /// Button text
  final String text;

  /// Text style
  final double fontSize;
  final Color textColor;
  final FontWeight fontWeight;
  final String? fontFamily;
  final TextAlign textAlign;

  /// Button styling
  final double width;
  final double height;
  final double borderRadius;
  final Color backgroundColor;
  final Color borderColor;

  /// Optional icons (support Icon or Image.asset)
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  /// Alignment for row content
  final MainAxisAlignment contentAlignment;

  const GoogleButton({
    super.key,
    required this.onPressed,
    this.text = "Button",
    this.fontSize = 21,
    this.textColor = Colors.black,
    this.fontWeight = FontWeight.w600,
    this.fontFamily,
    this.textAlign = TextAlign.center,
    this.width = 120,
    this.height = 48,
    this.borderRadius = 10,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.green,
    this.prefixIcon,
    this.suffixIcon,
    this.contentAlignment = MainAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisAlignment: contentAlignment,
          mainAxisSize: MainAxisSize.min, // shrink to fit content
          children: [
            if (prefixIcon != null) ...[
              prefixIcon!,
              const SizedBox(width: 6),
            ],
            Text(
              text,
              textAlign: textAlign,
              style: TextStyle(
                fontSize: fontSize,
                color: textColor,
                fontWeight: fontWeight,
                fontFamily: fontFamily,
              ),
            ),
            if (suffixIcon != null) ...[
              const SizedBox(width: 6),
              suffixIcon!,
            ],
          ],
        ),
      ),
    );
  }
}
