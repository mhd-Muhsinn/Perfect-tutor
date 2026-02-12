import 'package:flutter/material.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/pages/log_in_page.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/pages/sign_up_page.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/pages/tutor_request_page.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/pages/splash_screen.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/pages/welcome_page.dart';
import 'package:perfect_admin/modules/bottom_bar/widget/bottom_bar.dart';

class AppRoutess {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _buildRoute(SplashScreen(), settings);
      case '/login':
        return _buildRoute(LogInPage(), settings);
      case '/SignUp':
        return _buildRoute(SignUpScreen(), settings);
      case '/request':
        return _buildRoute(TrainerRequestScreen(), settings);
      case '/welcome':
        return _buildRoute(WelcomePage(), settings);
      case '/home':
        return _buildRoute(BottomBar(), settings);
      default:
        return _buildRoute(
            Scaffold(
              body: Center(
                child: Text("Page not found"),
              ),
            ),
            settings);
    }
  }

  static PageRouteBuilder _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right to Left
        const end = Offset.zero;
        const reverseBegin = Offset(-1.0, 0.0); // Left to Right on Pop
        const curve = Curves.ease;

        final tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        final reverseTween = Tween(begin: end, end: reverseBegin)
            .chain(CurveTween(curve: curve));

        final offsetAnimation = animation.drive(tween);
        final reverseOffsetAnimation = secondaryAnimation.drive(reverseTween);

        return SlideTransition(
          position: offsetAnimation,
          child: SlideTransition(
            position: reverseOffsetAnimation,
            child: child,
          ),
        );
      },
    );
  }
}
