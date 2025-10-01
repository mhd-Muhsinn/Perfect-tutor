import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:perfect_admin/data/cubits/tutor_info_cubit.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';
import 'package:perfect_admin/data/models/trainer_model.dart';
import 'package:perfect_admin/data/respositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _authRepository = AuthRepository();
  AuthBloc() : super(AuthInitial()) {
    on<CheckLoginStatusEvent>(_checkLoginStatus);
    on<SignInEvent>(_signIn);
    on<LogOutEvent>(_signOut);
    on<SignUpEvent>(_signUp);
  }

  Future<void> _signOut(LogOutEvent event, Emitter<AuthState> emit) async {
    try {
      await _authRepository.signout();
      emit(UnAuthenticated());
    } catch (e) {
      emit(AuthenticatedErrors(message: e.toString()));
    }
  }

  Future<void> _signIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user =
          await _authRepository.signInWithEmail(event.email, event.password);
      if (user != null) {
         final trainer= await _authRepository.getdetails(user.uid);   
          emit(Authenticated(user: user,info: trainer));
        return;
      } else {
        emit(AuthenticatedErrors(message: "Trainer not found"));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthenticatedErrors(message: e.message ?? 'Sign in failed'));
    }
  }

  Future<void> _checkLoginStatus(
      CheckLoginStatusEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await Future.delayed(Duration(seconds: 5), () async {
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          final trainer= await _authRepository.getdetails(user.uid);   
          emit(Authenticated(user: user,info: trainer));
          return;
        } else {
          emit(UnAuthenticated());
        }
      });
    } catch (e) {
      emit(AuthenticatedErrors(message: e.toString()));
    }
  }

  Future _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signUpUser(event.user);
      if (user != null) {
        emit(Authenticated(user: user));
      } else {
        emit(UnAuthenticated());
      }
    } catch (e) {}
  }
}
