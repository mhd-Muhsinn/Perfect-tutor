import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_admin/features/auth_become_tutor/presentation/blocs/trainer/trainer_request_state.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/auth_repository.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/tutor_request_repository.dart';
import 'package:perfect_admin/services/cloudinary_service.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/firebase_services.dart';
import 'trainer_request_event.dart';

class TrainerRequestBloc
    extends Bloc<TrainerRequestEvent, TrainerRequestState> {
  final tutorReqRepository = TutorRequestRepository();
  final cloudinaryService = CloudinaryService();
  final _authrepository = AuthRepository();

  TrainerRequestBloc() : super(TrainerRequestInitial()) {
    on<LoadCoursesEvent>(_onLoadCourses);
    on<SubmitTrainerRequestEvent>(_onSubmitTrainerRequest);
    on<TrainerRequestSubmittedCheck>(_reqsubmitcheck);
    on<checkApprovedTrainerEvent>(_checkTrainerApproved);
    on<ApprovedTrainerEvent>((event, emit) {
      emit(ApprovedTrainer());
    });
  }

  Future<void> _checkTrainerApproved(checkApprovedTrainerEvent event,
      Emitter<TrainerRequestState> emit) async {
    emit(TrainerRequestLoading());
    try {
      final user = await _authrepository.getCurrentUser();
      if (user != null) {
        final status = await tutorReqRepository.isTrainerApproved(user);
        if (status) {
          emit(ApprovedTrainer());
        } else {
          emit(NotApprovedTrainer());
        }
      }
    } catch (e) {}
  }

  Future<void> _reqsubmitcheck(TrainerRequestSubmittedCheck event,
      Emitter<TrainerRequestState> emit) async {
    try {
      final user = await _authrepository.getCurrentUser();
      if (user != null) {
        final status = await tutorReqRepository.requestSubmittedCheck(user);
        print(status);
        if (status == true) {
          emit(TrainerRequestSubmitted('Already submitted.'));
          final approved = await tutorReqRepository.isTrainerApproved(user);
          emit(approved == true ? ApprovedTrainer() : NotApprovedTrainer());
          return;
        } else {
          add(LoadCoursesEvent());
        }
      }
    } catch (e) {
      emit(TrainerRequestFailure('Failed to check request'));
    }
  }

  Future<void> _onLoadCourses(
      LoadCoursesEvent event, Emitter<TrainerRequestState> emit) async {
    try {
      final courses = await tutorReqRepository.fetchCourseNames();
      final user = await _authrepository.getCurrentUser();
      emit(TrainerRequestCoursesLoaded(courses, user!.uid));
    } catch (e) {
      emit(TrainerRequestFailure('Failed to load courses'));
    }
  }

  Future<void> _onSubmitTrainerRequest(
    SubmitTrainerRequestEvent event,
    Emitter<TrainerRequestState> emit,
  ) async {
    emit(TrainerRequestLoading());
    try {
      final photoUpload = await cloudinaryService.uploadImage(
        file: event.photo,
        folder: 'Trainers_photos',
      );

      if (photoUpload == null) {
        emit(TrainerRequestFailure('Failed to upload profile photo'));
        return;
      }
      final certUploads = await cloudinaryService.uploadCertificates(
        files: event.certificates,
      );
      if (certUploads.isEmpty && event.certificates.isNotEmpty) {
        emit(TrainerRequestFailure('Failed to upload any certifiacates'));
        return;
      }
      final user = await _authrepository.getCurrentUser();
      await tutorReqRepository.submitTutorRequest(
        uid: user!.uid,
        name: event.name,
        age: event.age,
        email: event.email,
        qualification: event.qualification,
        photoUrl: photoUpload['url']!,
        photoId: photoUpload['public_id']!,
        certificates: certUploads,
        courses: event.selectedCourses,
      );
      
      final info = await _authrepository.getdetails(user.uid);
      emit(TrainerRequestSuccess(info,uid: user.uid,));
    } catch (e) {
      emit(TrainerRequestFailure('Submission failed: ${e.toString()}'));
    }
  }


}
