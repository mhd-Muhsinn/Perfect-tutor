import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/core/constants/colors.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_state.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/features/home/presentation/blocs/bloc/tutor_home_bloc.dart';
import 'package:perfect_admin/widgets/logos/app_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          context.read<TutorInfoCubit>().setUser(state.info!);
          final sstate = context.read<TrainerRequestBloc>().state;
          if (sstate is ApprovedTrainer) {
            context.read<HomeBloc>().add(
                LoadTutorData(context.read<TutorInfoCubit>().state?.uid ?? ''));
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', (route) => false);
          } else {
            context
                .read<TrainerRequestBloc>()
                .add(TrainerRequestSubmittedCheck());

            Navigator.pushNamedAndRemoveUntil(
                context, '/request', (route) => false);
          }
          // Future.delayed(Duration(seconds: 2));
        }
        if (state is UnAuthenticated) {
          Navigator.pushNamedAndRemoveUntil(
              context, '/welcome', (route) => false);
        }
      },
      child: Scaffold(
          backgroundColor: PColors.backgrndPrimary,
          body: Center(child: AppLogo())),
    );
  }
}
