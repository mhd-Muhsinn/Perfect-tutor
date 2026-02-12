import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/core/constants/sizes.dart';
import 'package:perfect_admin/core/utils/resposive_config.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/widgets/welcome_page_buttons.dart';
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
        padding: EdgeInsets.symmetric(
            horizontal: size.percentHeight(0.05),
            vertical: size.percentHeight(0.05)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //welcoming messages
            WelcomeText(size: size),

            //welcome lottie 
            FadeInUp(
                duration: Duration(milliseconds: 1300), child: WelcomLottie()),

            //Login & Becoming tutor (SignUp page) - buttons
            Buttons(size: size),
          ],
        ),
      ),
    );
  }
}


//Welcome text and message.
class WelcomeText extends StatelessWidget {
  final ResponsiveConfig size;
  const WelcomeText({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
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
}

//Login and signUp buttons
class Buttons extends StatelessWidget {
  final ResponsiveConfig size;
  const Buttons({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        FadeInUp(
            duration: Duration(milliseconds: 1500),
            child: LoginSignUpButtonWrappingContainer(routeName: '/login',buttonText: "Login",)),
        SizedBox(
          height: size.spacingMedium,
        ),
        FadeInUp(
            duration: Duration(milliseconds: 1600),
            child: LoginSignUpButtonWrappingContainer(routeName: '/SignUp',buttonText: "Become a Tutor",))
      ],
    );
  }
}

//Rounded radius container for buttons.
class LoginSignUpButtonWrappingContainer extends StatelessWidget {
  final String routeName;
  final String buttonText;
  const LoginSignUpButtonWrappingContainer({super.key, required this.routeName,required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.only(top: 3, left: 3),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            border: Border(
              bottom: BorderSide(color: Colors.black),
              top: BorderSide(color: Colors.black),
              left: BorderSide(color: Colors.black),
              right: BorderSide(color: Colors.black),
            )),
        child: WelcomePageButtons(
          onpressed: () {
            Navigator.pushNamed(context, routeName);
          },
          text: buttonText,
        ),
      ),
    );
  }
}
