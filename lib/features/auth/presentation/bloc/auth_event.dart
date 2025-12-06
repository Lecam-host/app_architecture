import 'package:equatable/equatable.dart';

/// Base class for all auth events
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Event for login request
class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// Event for logout request
class LogoutRequested extends AuthEvent {}

/// Event to check authentication status
class CheckAuthStatus extends AuthEvent {}
