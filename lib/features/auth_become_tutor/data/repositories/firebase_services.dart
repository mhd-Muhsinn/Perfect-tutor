import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/auth_repository.dart';

class FirebaseServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

Future<List<Map<String, dynamic>>> fetchCourses() async {
  final snapshot = await _firestore.collection('courses').get();
  return snapshot.docs.map((doc) {
    return {
      "id": doc.id,         
      "name": doc['name'],   
    };
  }).toList();
}


  Future<bool> requestSubmittedCheck(String uid) async {
    final doc = await _firestore.collection('tutor_requests').doc(uid).get();
    print(' ${doc.exists} do cexitsss ');
    return doc.exists;
  }

  Future<void> submitTrainerRequest({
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
    await _firestore
        .collection('tutors')
        .doc(uid)
        .update({
        'photo': {
          'url': photoUrl,
          'public_id': photoId,
           },
          'certificates': certificates,
          'qualification': qualification,
          'MyCourses': courses,
          'age' : age
          });
    await _firestore.collection('tutor_requests').doc(uid).set({
      'name': name,
      'age': age,
      'email': email,
      'qualification': qualification,
      'photo': {
        'url': photoUrl,
        'public_id': photoId,
      },
      'certificates': certificates, // like: [{url: ..., public_id: ...}, {...}]
      'selectedCourses': courses,
      'status': false,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Future<bool> checkRequestApproved(String uid) async {
    final doc = await _firestore.collection('tutor_requests').doc(uid).get();
    if (!doc.exists) return false;
    final data = doc.data();
    if (data == null) return false;
    if (data['status'] == true) {
      print('hello');
      return true;
    } else {
      return false;
    }
    ;
  }

  void addTrainer(User user, String name) async {
    await _firestore.collection('tutors').doc(user.uid).set({
      'email': user.email,
      'name': name,
      'createdAt': Timestamp.now(),
      'photourl': ''
    });
  }
    void addTrainerDetailsDocId(String uid, String detailDocId) async {
    await _firestore.collection('tutors').doc(uid).update({
      'details': detailDocId,
    });
  }

   Future<TrainerInfoModel> getUserdetails(String uid) async {
    final doc = await _firestore.collection('tutors').doc(uid).get();
    final trainerinfo = TrainerInfoModel(
        name: doc['name'],
        email: doc['email'],
        photoUrl: doc['photourl'] ?? '', qualification: doc['qualification'] ?? '',certificates: List<Map<String, dynamic>>.from(
      doc['certificates'] ?? [],
    ),
    courses: List<Map<String, dynamic>>.from(
      doc['MyCourses'] ?? [],
    ), uid: uid);
    return trainerinfo;
  }
}
