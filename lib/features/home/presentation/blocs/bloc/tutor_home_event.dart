part of 'tutor_home_bloc.dart';

// Events
abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadTutorData extends HomeEvent {
  final String tutorUid;

  const LoadTutorData(this.tutorUid);

  @override
  List<Object?> get props => [tutorUid];
}

class RequestNewCourse extends HomeEvent {
  final String tutorUid;
  final List<Map<String, dynamic>> newCourses;
  final List<Map<String, dynamic>> newCertificates;

  const RequestNewCourse({
    required this.tutorUid,
    required this.newCourses,
    required this.newCertificates,
  });

  @override
  List<Object?> get props => [tutorUid, newCourses, newCertificates];
}

class RefreshDashboard extends HomeEvent {
  final String tutorUid;

  const RefreshDashboard(this.tutorUid);

  @override
  List<Object?> get props => [tutorUid];
}
