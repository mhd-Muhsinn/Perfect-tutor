import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/features/activity/data/repositories/activity_repository_impl.dart';
import 'package:perfect_admin/features/activity/data/repositories/media_repository_imp.dart';
import 'package:perfect_admin/features/activity/domain/repositories/activity_repository.dart';
import 'package:perfect_admin/features/activity/domain/repositories/media_repository.dart';
import 'package:perfect_admin/features/activity/domain/usecases/create_daily_insight.dart';
import 'package:perfect_admin/features/activity/domain/usecases/create_quiz.dart';
import 'package:perfect_admin/features/activity/domain/usecases/delete_daily_insight.dart';
import 'package:perfect_admin/features/activity/domain/usecases/delete_media.dart';
import 'package:perfect_admin/features/activity/domain/usecases/update_daily_insight.dart';
import 'package:perfect_admin/features/activity/domain/usecases/upload_media.dart';
import 'package:perfect_admin/features/activity/presentation/blocs/acitivity/activity_bloc.dart';
import 'package:perfect_admin/features/activity/presentation/blocs/cubits/course_cubit.dart';
import 'package:perfect_admin/features/activity/presentation/blocs/media/media_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/auth/auth_bloc.dart';
import 'package:perfect_admin/features/communication/data/repositories/call_repository.dart';
import 'package:perfect_admin/features/communication/data/services/chat_service.dart';
import 'package:perfect_admin/features/communication/presentation/blocs/call_listener/call_listener_event.dart';
import 'package:perfect_admin/features/communication/presentation/blocs/chat/chat_bloc.dart';
import 'package:perfect_admin/features/communication/presentation/blocs/chat_message.dart/chat_message_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_event.dart';
import 'package:perfect_admin/data/cubits/bottom_bar_cubit.dart';
import 'package:perfect_admin/features/communication/presentation/blocs/chat_with_admin_cubit/chat_with_admin_cubit.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/cubits/image_certificate_cubit.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/features/communication/presentation/factories/call_action_bloc_factory.dart';
import 'package:perfect_admin/features/communication/presentation/factories/call_listener_bloc_factory.dart';
import 'package:perfect_admin/features/home/presentation/blocs/bloc/tutor_home_bloc.dart';
import 'package:perfect_admin/firebase_options.dart';

import 'package:perfect_admin/routes.dart';
import 'package:perfect_admin/services/cloudinary_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiRepositoryProvider(
    providers: [
      RepositoryProvider<CallRepository>(create: (context) => CallRepository()),
      RepositoryProvider<MediaRepository>(
            create: (context) => MediaRepositoryImpl(CloudinaryService())),
        RepositoryProvider<ActivityRepository>(
            create: (context) =>
                ActivityRepositoryImpl(FirebaseFirestore.instance)),
      
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=>HomeBloc()),
        BlocProvider(create: (_) => TutorInfoCubit()),
        BlocProvider(create: (_) => AuthBloc()..add(CheckLoginStatusEvent())),
        BlocProvider(
            create: (_) =>
                TrainerRequestBloc()..add(checkApprovedTrainerEvent())),
        BlocProvider(create: (_) => PhotoCubit()),
        BlocProvider(create: (_) => CertificateCubit()),
        BlocProvider(create: (_) => BottomNavCubit()),
        BlocProvider(create: (context) => TutorChatBloc(ChatService())),
        BlocProvider(create: (context) => ChatMessageBloc()),
        BlocProvider(create: (context) => ChatWithAdminCubit()),
        BlocProvider(create: (context) => CallActionBlocFactory.create()),
        BlocProvider(
            create: (context) =>
                CallListenerBlocFactory.create()..add(StartCallListening())),
                 BlocProvider(
            create: (context) => MediaBloc(
                deleteMedia: DeleteMedia(
                    RepositoryProvider.of<MediaRepository>(context)),
                uploadMedia: UploadMedia(CloudinaryService())),
          ),
                    BlocProvider<ActivityBloc>(
              create: (context) => ActivityBloc(
                  createDailyInsight: CreateDailyInsight(
                      RepositoryProvider.of<ActivityRepository>(context)),
                  updateDailyInsight: UpdateDailyInsight(
                      RepositoryProvider.of<ActivityRepository>(context)),
                  deleteDailyInsight: DeleteDailyInsight(
                      RepositoryProvider.of<ActivityRepository>(context)),
                  createQuiz: CreateQuiz(
                      RepositoryProvider.of<ActivityRepository>(context)))),
                                BlocProvider(
              create: (context) => CourseCubit(FirebaseFirestore.instance)),
      ],
      child: MyApp(),
    ),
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
