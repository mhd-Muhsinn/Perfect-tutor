import 'package:equatable/equatable.dart';
import 'dart:io';

abstract class TrainerRequestEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCoursesEvent extends TrainerRequestEvent {}

class SubmitTrainerRequestEvent extends TrainerRequestEvent {
  final String name;
  final int age;
  final String email;
  final String qualification;
  final File photo;
  final List<File> certificates;
  final List<Map<String, dynamic>> selectedCourses;
  final String uid;

  SubmitTrainerRequestEvent({
    required this.uid,
    required this.name,
    required this.age,
    required this.email,
    required this.qualification,
    required this.photo,
    required this.certificates,
    required this.selectedCourses,
  });
}

class TrainerRequestCertificatesUploaded extends TrainerRequestEvent {}

class TrainerRequestSubmittedCheck extends TrainerRequestEvent {}

class checkApprovedTrainerEvent extends TrainerRequestEvent {}

class ApprovedTrainerEvent extends TrainerRequestEvent {}
