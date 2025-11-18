// import 'package:dartz/dartz.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthRepo {
//   final FirebaseAuth _firebaseAuth;

//   AuthRepo({FirebaseAuth? firebaseAuth})
//     : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

//   Future<Either<String, UserCredential>> loginWithPhone({
//     required String phone,
//     required String password,
//   }) async {
//     try {
//       // Convert phone to email format
//       String phoneEmail = '${phone.trim()}@cakeapp.com';

//       final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
//         email: phoneEmail,
//         password: password,
//       );

//       return Right(userCredential);
//     } on FirebaseAuthException catch (e) {
//       return Left(_handleFirebaseAuthError(e));
//     } catch (e) {
//       return Left('An unexpected error occurred. Please try again.');
//     }
//   }

//   Future<Either<String, UserCredential>> signupWithPhone({
//     required String name,
//     required String phone,
//     required String password,
//   }) async {
//     try {
//       // Convert phone to email format
//       String phoneEmail = '${phone.trim()}@cakeapp.com';

//       final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
//         email: phoneEmail,
//         password: password,
//       );

//       // Update user profile with name
//       await userCredential.user?.updateDisplayName(name);
//       await userCredential.user?.reload();

//       return Right(userCredential);
//     } on FirebaseAuthException catch (e) {
//       return Left(_handleFirebaseAuthError(e));
//     } catch (e) {
//       return Left('An unexpected error occurred. Please try again.');
//     }
//   }

//   Future<Either<String, void>> signOut() async {
//     try {
//       await _firebaseAuth.signOut();
//       return const Right(null);
//     } catch (e) {
//       return const Left('Failed to sign out. Please try again.');
//     }
//   }

//   User? getCurrentUser() {
//     return _firebaseAuth.currentUser;
//   }

//   Stream<User?> authStateChanges() {
//     return _firebaseAuth.authStateChanges();
//   }

//   String _handleFirebaseAuthError(FirebaseAuthException e) {
//     switch (e.code) {
//       case 'user-not-found':
//         return 'No user found with this phone number.';
//       case 'wrong-password':
//         return 'Wrong password provided.';
//       case 'invalid-email':
//         return 'Invalid phone number.';
//       case 'user-disabled':
//         return 'This account has been disabled.';
//       case 'invalid-credential':
//         return 'Invalid phone number or password.';
//       case 'weak-password':
//         return 'The password provided is too weak.';
//       case 'email-already-in-use':
//         return 'An account already exists for this phone number.';
//       case 'operation-not-allowed':
//         return 'Phone/password accounts are not enabled.';
//       default:
//         return 'Authentication failed. Please try again.';
//     }
//   }
// }
