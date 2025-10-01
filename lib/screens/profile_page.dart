import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:perfect_admin/data/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/widgets/logout_pop_dialog.dart';
import '../core/constants/colors.dart';
import '../core/utils/resposive_config.dart';
import '../data/cubits/tutor_info_cubit.dart';
import '../widgets/option_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = ResponsiveConfig(context);
    return Scaffold(
      backgroundColor: PColors.backgrndPrimary,
      body: Column(
        children: [
          SizedBox(height: size.percentHeight(0.15)),
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              _buildProfileImage(context),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: PColors.white,
                  border: Border.all(color: PColors.primary, width: 2),
                ),
                padding: const EdgeInsets.all(4),
                child: const Icon(Icons.image, color: PColors.primary),
              ),
            ],
          ),
          SizedBox(height: size.spacingSmall),
          Text(
            context.watch<TutorInfoCubit>().state!.name,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: size.spacingSmall),
          Text(
            context.watch<TutorInfoCubit>().state!.email,
            style: TextStyle(color: PColors.grey),
          ),
          SizedBox(height: size.spacingMedium),
          _buildSettingsOptions(context)
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    return CircleAvatar(
        radius: 50,
        backgroundColor: PColors.containerBackground,
        backgroundImage:
            NetworkImage(context.read<TutorInfoCubit>().state!.photoUrl));
  }

  Widget _buildSettingsOptions(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
          color: PColors.backgrndPrimary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: PColors.grey)),
      child: Column(
        children: [
          ProfileOptionTile(
            icon: IconlyLight.profile,
            title: 'Edit Profile',
            onTap: () {},
          ),
          ProfileOptionTile(
            icon: IconlyLight.notification,
            title: 'Notifications',
            onTap: () {},
          ),
          ProfileOptionTile(
            icon: IconlyLight.shield_done,
            title: 'Terms & Conditions',
            onTap: () {},
          ),
          ProfileOptionTile(
            icon: IconlyLight.info_circle,
            title: 'Help Center',
            onTap: () {},
          ),
          ProfileOptionTile(
            icon: IconlyLight.logout,
            title: 'Logout',
            onTap: () {
              PopDialogs.showLogoutDialog(context, () {
                context.read<AuthBloc>().add(LogOutEvent());
                Navigator.pushNamedAndRemoveUntil(
                    context, '/welcome', (route)=>false);
                    context.read<TutorInfoCubit>().clearUser();
              });
            },
          ),
        ],
      ),
    );
  }
}

class DialogFb1 extends StatelessWidget {
  const DialogFb1({Key? key}) : super(key: key);
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: MediaQuery.of(context).size.width / 1.4,
        height: MediaQuery.of(context).size.height / 4,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(12, 26),
                  blurRadius: 50,
                  spreadRadius: 0,
                  color: Colors.grey.withOpacity(.1)),
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 15,
            ),
            const Text("How are you doing?",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 3.5,
            ),
            const Text("This is a sub text, use it to clarify",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w300)),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SimpleBtn1(text: "Great", onPressed: () {}),
                SimpleBtn1(
                  text: "Not bad",
                  onPressed: () {},
                  invertedColors: true,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class SimpleBtn1 extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final bool invertedColors;
  SimpleBtn1(
      {required this.text,
      required this.onPressed,
      this.invertedColors = false,
      Key? key})
      : super(key: key);
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ButtonStyle(
            elevation: WidgetStateProperty.all(0),
            alignment: Alignment.center,
            side: MaterialStateProperty.all(
                BorderSide(width: 1, color: primaryColor)),
            padding: MaterialStateProperty.all(
                const EdgeInsets.only(right: 25, left: 25, top: 0, bottom: 0)),
            backgroundColor: MaterialStateProperty.all(
                invertedColors ? accentColor : primaryColor),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            )),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              color: invertedColors ? primaryColor : accentColor, fontSize: 16),
        ));
  }
}
