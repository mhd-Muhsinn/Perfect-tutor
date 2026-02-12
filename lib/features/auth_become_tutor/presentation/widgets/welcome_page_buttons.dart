import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/colors.dart';

class WelcomePageButtons extends StatelessWidget {
  final VoidCallback onpressed;
  final String text;
  WelcomePageButtons({super.key, required this.onpressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: double.infinity,
      height: 60,
      onPressed: () {
        onpressed();
      },
      color: PColors.primary,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      child: Text(
        text,
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: PColors.textWhite),
      ),
    );
  }
}
