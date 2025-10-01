import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/data/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/data/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/data/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/data/cubits/bottom_bar_cubit.dart';
import 'package:perfect_admin/data/cubits/image_certificate_cubit.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/firebase_options.dart';

import 'package:perfect_admin/routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => TutorInfoCubit()),
    BlocProvider(create: (_) => AuthBloc()..add(CheckLoginStatusEvent())),
    BlocProvider(
        create: (_) => TrainerRequestBloc()..add(checkApprovedTrainerEvent())),
    BlocProvider(create: (_) => PhotoCubit()),
    BlocProvider(create: (_) => CertificateCubit()),
    BlocProvider(create: (_) => BottomNavCubit())
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        title: 'perfect_trainer',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        onGenerateRoute: AppRoutess.onGenerateRoute,
      ),
    );
  }
}
