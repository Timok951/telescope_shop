part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSignedUp extends AuthState {}
class AuthLoggedIn extends AuthState {}
class AuthEmailNotVerified extends AuthState {}
class AuthPasswordResetEmailSent extends AuthState {}
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}