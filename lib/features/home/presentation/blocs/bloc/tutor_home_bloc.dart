import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

part 'tutor_home_event.dart';
part 'tutor_home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final FirebaseFirestore _firestore;

  HomeBloc({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        super(HomeInitial()) {
    on<LoadTutorData>(_onLoadTutorData);
    on<RequestNewCourse>(_onRequestNewCourse);
    on<RefreshDashboard>(_onRefreshDashboard);
  }

 Future<void> _onLoadTutorData(
  LoadTutorData event,
  Emitter<HomeState> emit,
) async {
  emit(HomeLoading());

  try {
    // 1️Fetch tutor document
    final tutorDoc =
        await _firestore.collection('tutors').doc(event.tutorUid).get();

    if (!tutorDoc.exists) {
      emit(const HomeError('Tutor not found'));
      return;
    }

    final tutorData = tutorDoc.data()!;

    // 2 Read tutor selected courses
    final selectedCourses = List<Map<String, dynamic>>.from(
      tutorData['MyCourses'] ?? [],
    );

    // 3️ Fetch ALL tutor courses ONCE
    final coursesSnapshot = await _firestore
        .collection('courses')
        .where('course_tutors', arrayContains: event.tutorUid)
        .get();

    // 4️Calculate TOTAL students
    int totalStudents = 0;
    for (var doc in coursesSnapshot.docs) {
      totalStudents += (doc.data()['studentsCount'] ?? 0) as int;
    }



    // 5️ Build course list with student counts
    final List<Map<String, dynamic>> coursesWithDetails = [];

    for (var course in selectedCourses) {
      final courseId = course['id'];

      final matchingCourse = coursesSnapshot.docs.firstWhere(
        (d) => d.id == courseId,
      );

      coursesWithDetails.add({
        'courseId': courseId,
        'courseName': course['name'],
        'studentCount':
            matchingCourse.data()['studentsCount'] ?? 0,
      });
    }

    //  Count pending course requests
    final requestsSnapshot = await _firestore
        .collection('tutor_new_course_request')
        .where('tutorUid', isEqualTo: event.tutorUid)
        .where('status', isEqualTo: false)
        .get();

    // Emit final state
    emit(HomeLoaded(
      tutorData: tutorData,
      courses: coursesWithDetails,
      totalStudents: totalStudents,
      courseRequests: requestsSnapshot.docs.length,
    ));
  } catch (e) {
    emit(HomeError('Failed to load dashboard: ${e.toString()}'));
  }
}


  Future<void> _onRequestNewCourse(
    RequestNewCourse event,
    Emitter<HomeState> emit,
  ) async {
    emit(CourseRequestSubmitting());
    try {
      // Fetch tutor data
      final tutorDoc =
          await _firestore.collection('tutors').doc(event.tutorUid).get();

      if (!tutorDoc.exists) {
        emit(const HomeError('Tutor not found'));
        return;
      }

      final tutorData = tutorDoc.data()!;

      // Create new course request document
      final requestData = {
        'tutorUid': event.tutorUid,
        'name': tutorData['name'],
        'email': tutorData['email'],
        'age': tutorData['age'],
        'qualification': tutorData['qualification'],
        'photo': tutorData['photo'],
        'existingCertificates': List<Map<String, dynamic>>.from(
        tutorData['certificates'] ?? [],
      ),
        'newCertificates':
            event.newCertificates, 
        'requestedCourses': event.newCourses,
        'existingCourses':  List<Map<String, dynamic>>.from(
        tutorData['MyCourses'] ?? [],
      ),
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      };

      await _firestore.collection('tutor_new_course_request').add(requestData);

      emit(
          const CourseRequestSuccess('Course request submitted successfully!'));

      add(LoadTutorData(event.tutorUid));
    } catch (e) {
      emit(HomeError('Failed to submit request: ${e.toString()}'));
    }
  }

  Future<void> _onRefreshDashboard(
    RefreshDashboard event,
    Emitter<HomeState> emit,
  ) async {

    add(LoadTutorData(event.tutorUid));
  }
}
