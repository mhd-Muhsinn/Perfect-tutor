import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/constants/sizes.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/widgets/buttons/button_1.dart';
import 'package:perfect_admin/widgets/buttons/rounded_button.dart';
import 'package:perfect_admin/widgets/lottie/welcom_lottie.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = ResponsiveConfig(context);
    return Scaffold(
      backgroundColor: PColors.backgrndPrimary,
      body: Container(
        width: double.infinity,
        height: size.screenHeight,
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildWelcometext(size),
            FadeInUp(
                duration: Duration(milliseconds: 1300), child: WelcomLottie()),
            _buildbuttons(context, size),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcometext(ResponsiveConfig size) {
    return Column(
      children: <Widget>[
        FadeInUp(
          duration: Duration(milliseconds: 1000),
          child: Text(
            "Welcome",
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: PSizes.fontSizeLg),
          ),
        ),
        SizedBox(
          height: size.spacingSmall,
        ),
        FadeInUp(
            duration: Duration(milliseconds: 1200),
            child: Text(
              "Become a Trainer in Perfect and Achieve your Dreams with us.",
              textAlign: TextAlign.center,
              style:
                  TextStyle(color: PColors.grey, fontSize: PSizes.fontSizeMd),
            )),
      ],
    );
  }

  Widget _buildbuttons(BuildContext context, ResponsiveConfig size) {
    return Column(
      children: <Widget>[
        FadeInUp(
            duration: Duration(milliseconds: 1500),
            child: RoundedButton(
              text: 'Login',
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
            )),
        SizedBox(
          height: size.spacingMedium,
        ),
        FadeInUp(
            duration: Duration(milliseconds: 1600),
            child: RoudedButtonContainer())
      ],
    );
  }
}

class RoudedButtonContainer extends StatelessWidget {
  const RoudedButtonContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 3, left: 3),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border(
            bottom: BorderSide(color: Colors.black),
            top: BorderSide(color: Colors.black),
            left: BorderSide(color: Colors.black),
            right: BorderSide(color: Colors.black),
          )),
      child: Button1(
        onpressed: () {
          Navigator.pushNamed(context, '/SignUp');
        },
      ),
    );
  }
}
