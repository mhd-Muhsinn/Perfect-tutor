import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';

abstract class TrainerRequestState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TrainerRequestInitial extends TrainerRequestState {}

class TrainerRequestLoading extends TrainerRequestState {}

class TrainerRequestCoursesLoaded extends TrainerRequestState {
  final List<Map<String,dynamic>> courses;
  final String uid;
  TrainerRequestCoursesLoaded(this.courses, this.uid);
}

class TrainerRequestSuccess extends TrainerRequestState {
  final String uid;
  final TrainerInfoModel info;
  TrainerRequestSuccess(this.info, {required this.uid});
}

class TrainerRequestFailure extends TrainerRequestState {
  final String message;
  TrainerRequestFailure(this.message);
}

class TrainerRequestSubmitted extends TrainerRequestState {
  final String message;
  TrainerRequestSubmitted(this.message);
}

class ApprovedTrainer extends TrainerRequestState {}

class NotApprovedTrainer extends TrainerRequestState {}
