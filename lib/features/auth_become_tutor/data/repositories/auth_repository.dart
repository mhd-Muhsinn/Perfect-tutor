import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';
import 'package:perfect_admin/data/models/trainer_model.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/firebase_services.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _firebase = FirebaseServices();

  Future<User?> getCurrentUser() async {
    return _auth.currentUser;
  }

  Future<User?> signInWithEmail(String email, String password) async {
    final userCredential = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    return userCredential.user;
  }

  Future<void> signout() async {
    await _auth.signOut();
  }

  Future<User?> signUpUser(TrainerModel trainer) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
        email: trainer.email.toString(), password: trainer.password.toString());

    final _trainer = userCredential.user;

    if (_trainer != null) {
      _firebase.addTrainer(_trainer, trainer.name);
    }
    return _trainer;
  }

   Future<TrainerInfoModel> getdetails(String uid) async {
    final details = await _firebase.getUserdetails(uid);
    return details;
  }
  Future<void> forgotPasswordemail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

}
