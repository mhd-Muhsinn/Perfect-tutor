import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:perfect_admin/core/constants/images_strings.dart';

class WelcomLottie extends StatelessWidget {
  const WelcomLottie({super.key});

  @override
  Widget build(BuildContext context) {
    return     
     Container(
      alignment: Alignment.center,
      width: double.infinity,
      child: Lottie.asset(
        PImages.welcomeLottie
      )
    );
  }
}