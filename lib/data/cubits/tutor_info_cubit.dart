import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/firebase_services.dart';

class TutorInfoCubit extends Cubit<TrainerInfoModel?> {
  TutorInfoCubit() : super(null);

  void setUser(TrainerInfoModel trainerInfoModel) async {
    emit(trainerInfoModel);
  }

  void clearUser() => emit(null);
}


