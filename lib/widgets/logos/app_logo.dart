import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/images_strings.dart';

class AppLogo extends StatelessWidget {
  final double? height;
  final double? width;
   AppLogo({super.key,  this.height,  this.width});

  @override
  Widget build(BuildContext context) {
    return Image.asset(PImages.appLogo, width: width, height: height);
  }
}
