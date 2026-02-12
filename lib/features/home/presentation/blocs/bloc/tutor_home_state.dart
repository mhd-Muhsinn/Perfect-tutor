part of 'tutor_home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final Map<String, dynamic> tutorData;
  final List<Map<String, dynamic>> courses;
  final int totalStudents;
  final int courseRequests;

  const HomeLoaded({
    required this.tutorData,
    required this.courses,
    required this.totalStudents,
    required this.courseRequests,
  });

  @override
  List<Object?> get props => [tutorData, courses, totalStudents, courseRequests];
}

class CourseRequestSubmitting extends HomeState {}

class CourseRequestSuccess extends HomeState {
  final String message;

  const CourseRequestSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class HomeError extends HomeState {
  final String error;

  const HomeError(this.error);

  @override
  List<Object?> get props => [error];
}