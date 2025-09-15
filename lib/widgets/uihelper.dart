import 'package:flutter/material.dart';

// usage example: UiHelper.CustomImage("imagename.png")
class UiHelper {

  static Widget CustomImage({
    required String img,
    double? w,
    double? h,
  }) {
    return Image.asset(
      "assets/images/$img",
      width: w,   // null = use image’s natural width
      height: h,  // null = use image’s natural height
      fit: BoxFit.contain,
    );
  }


  static Text CustomText({
    required String text,
    required Color color,
    required FontWeight fontweight,
    String? fontfamily,
    required double fontsize,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        fontFamily: fontfamily ?? "regular",
        fontWeight: fontweight,
        color: color,
      ),
    );
  }
}