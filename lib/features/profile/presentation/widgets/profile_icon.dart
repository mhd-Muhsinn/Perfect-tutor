import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/auth/auth_bloc.dart';

class ProfileIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Menu>(
      color: Colors.white,
      icon: const Icon(Icons.logout),
      offset: const Offset(0, 40),
      onSelected: (Menu item) {},
      itemBuilder: (BuildContext context) => <PopupMenuEntry<Menu>>[
        PopupMenuItem<Menu>(
          textStyle: TextStyle(backgroundColor: Colors.white),
          value: Menu.itemThree,
          child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue,
              ),
              onPressed: () {
                context.read<AuthBloc>().add(LogOutEvent());
                Navigator.pushNamedAndRemoveUntil(
                    context, '/welcome', (route) => false);
              },
              child: const Text('Sign Out')),
        ),
      ],
    );
  }
}

enum Menu { itemOne, itemTwo, itemThree }
