import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:test_app/core/services/firebase_service.dart';
import 'package:test_app/features/auth/models/user_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final FirebaseService _authService;

  AuthCubit(this._authService) : super(AuthInitial());

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    if (state is AuthLoading) return;

    emit(AuthLoading());

    try {
      final user = await _authService.signUp(
        email: email,
        password: password,
        name: name,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (state is AuthLoading) return;

    emit(AuthLoading());

    try {
      final user = await _authService.login(
        email: email,
        password: password,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  Future<void> signOut() async {
    try {
      await _authService.signOut();
      emit(AuthInitial());
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('user-not-found')) {
      return 'No user found with this email address.';
    } else if (error.toString().contains('wrong-password')) {
      return 'Incorrect password. Please try again.';
    } else if (error.toString().contains('email-already-in-use')) {
      return 'This email is already registered.';
    } else if (error.toString().contains('weak-password')) {
      return 'Password is too weak. Please use a stronger password.';
    } else if (error.toString().contains('invalid-email')) {
      return 'Invalid email address format.';
    } else if (error.toString().contains('network-request-failed')) {
      return 'Network error. Please check your internet connection.';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}
