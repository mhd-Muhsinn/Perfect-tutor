import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/colors.dart';

class Button1 extends StatelessWidget {
  final VoidCallback onpressed;
  Button1({
    super.key,
    required this.onpressed,
  });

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
        "Become a Trainer",
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: PColors.textWhite),
      ),
    );
  }
}
