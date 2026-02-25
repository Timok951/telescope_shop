import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthBloc() : super(AuthInitial()) {
    on<SignUpEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        await userCredential.user!.sendEmailVerification();
        emit(AuthSignedUp());
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? "Ошибка регистрации"));
      }
    });

    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        if (userCredential.user!.emailVerified) {
          emit(AuthLoggedIn());
        } else {
          emit(AuthEmailNotVerified());
        }
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? "Ошибка входа"));
      }
    });

    on<SendPasswordResetEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.sendPasswordResetEmail(email: event.email);
        emit(AuthPasswordResetEmailSent());
      } on FirebaseAuthException catch (e) {
        emit(AuthError(e.message ?? "Ошибка сброса пароля"));
      }
    });

    on<SignOutEvent>((event, emit) async {
      await _auth.signOut();
      emit(AuthInitial());
    });
  }
}