// // ignore_fo
//r_file: file_names

// import 'package:firebase_auth/firebase_auth.dart';

// class UserModel {
//   final String uid;
//   final String? name;
//   final String? email;
//   final String? phoneNumber;

//   UserModel({required this.uid, this.name, this.email, this.phoneNumber});

//   factory UserModel.fromFirebaseUser(User user) {
//     return UserModel(
//       uid: user.uid,
//       name: user.displayName,
//       email: user.email,
//       phoneNumber: user.phoneNumber,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'uid': uid,
//       'name': name,
//       'email': email,
//       'phoneNumber': phoneNumber,
//     };
//   }

// ignore_for_file: file_names

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       uid: json['uid'] as String,
//       name: json['name'] as String?,
//       email: json['email'] as String?,
//       phoneNumber: json['phoneNumber'] as String?,
//     );
//   }
// }
