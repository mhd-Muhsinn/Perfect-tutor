import 'package:firebase_auth/firebase_auth.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/firebase_services.dart';

class TutorRequestRepository {
  final _firebase = FirebaseServices();

  Future<bool> requestSubmittedCheck(User user) async {
    //chekcing the request is submitted by the tutor.
    final status = await _firebase.requestSubmittedCheck(user.uid);
    return status;
  }

  Future<bool> isTrainerApproved(User user) async {
    //checking status the request that was submitted by the tutor
    final status = await _firebase.checkRequestApproved(user.uid);
    print(user.uid);
    return status;
  }

  Future<void> submitTutorRequest({
    required String name,
    required String uid,
    required int age,
    required String email,
    required String qualification,
    required String photoUrl,
    required String photoId,
    required List<Map<String, String>> certificates, // URL + ID
    required List<Map<String, dynamic>> courses,
  }) async {
    await _firebase.submitTrainerRequest(
      uid: uid,
        name: name,
        age: age,
        email: email,
        qualification: qualification,
        photoUrl: photoUrl,
        photoId: photoId,
        certificates: certificates,
        courses: courses);
        
  }



  Future<List<Map<String,dynamic>>> fetchCourseNames() async {
    final courses = await _firebase.fetchCourses();
    return courses;
  }

}
