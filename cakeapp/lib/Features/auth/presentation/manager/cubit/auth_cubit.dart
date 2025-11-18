// import 'package:cakeapp/Features/auth/data/repos/auth_repo.dart';
// import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class AuthCubit extends Cubit<AuthState> {
//   final AuthRepo authRepo;

//   AuthCubit(this.authRepo) : super(AuthInitial()) {
//     _checkAuthStatus();
//   }

//   void _checkAuthStatus() {
//     final user = authRepo.getCurrentUser();
//     if (user != null) {
//       emit(AuthAuthenticated(user));
//     } else {
//       emit(AuthUnauthenticated());
//     }
//   }

//   Future<void> loginWithPhone({
//     required String phone,
//     required String password,
//   }) async {
//     emit(AuthLoading());

//     final result = await authRepo.loginWithPhone(
//       phone: phone,
//       password: password,
//     );

//     result.fold((error) => emit(AuthError(error)), (userCredential) {
//       if (userCredential.user != null) {
//         emit(AuthAuthenticated(userCredential.user!));
//       } else {
//         emit(const AuthError('Login failed. Please try again.'));
//       }
//     });
//   }

//   Future<void> signupWithPhone({
//     required String name,
//     required String phone,
//     required String password,
//   }) async {
//     emit(AuthLoading());

//     final result = await authRepo.signupWithPhone(
//       name: name,
//       phone: phone,
//       password: password,
//     );

//     result.fold((error) => emit(AuthError(error)), (userCredential) {
//       if (userCredential.user != null) {
//         emit(AuthAuthenticated(userCredential.user!));
//       } else {
//         emit(const AuthError('Signup failed. Please try again.'));
//       }
//     });
//   }

//   Future<void> signOut() async {
//     final result = await authRepo.signOut();

//     result.fold(
//       (error) => emit(AuthError(error)),
//       (_) => emit(AuthUnauthenticated()),
//     );
//   }

//   void listenToAuthChanges() {
//     authRepo.authStateChanges().listen((user) {
//       if (user != null) {
//         emit(AuthAuthenticated(user));
//       } else {
//         emit(AuthUnauthenticated());
//       }
//     });
//   }
// }
