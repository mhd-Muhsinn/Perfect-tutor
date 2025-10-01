import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/utils/device_utilty.dart';

class SignInUpBar extends StatelessWidget implements PreferredSizeWidget {
  String inOrUP;
  String description;
  SignInUpBar({super.key, required this.inOrUP, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 28, bottom: 30),
      decoration: BoxDecoration(
        color: PColors.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Text(
            inOrUP,
            style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: PColors.textWhite),
          ),
          SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(130);
}
