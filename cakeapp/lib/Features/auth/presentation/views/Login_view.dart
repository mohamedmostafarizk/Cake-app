// // ignore_for_file: file_names, avoid_print, unused_field
// import 'package:cakeapp/Core/utils/app_router.dart';
// import 'package:cakeapp/Core/utils/styles2.dart';
// import 'package:cakeapp/Core/widgets/CustomButton2.dart';
// import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_cubit.dart';
// import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';

// class LoginView extends StatefulWidget {
//   const LoginView({super.key});

//   @override
//   State<LoginView> createState() => _LoginViewState();
// }

// class _LoginViewState extends State<LoginView> {
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _obscurePassword = true;

//   // Error messages
//   String? _phoneError;
//   String? _passwordError;

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   String? _validatePhone(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     // Remove any non-digit characters for validation
//     String digitsOnly = value.replaceAll(RegExp(r'\D'), '');
//     if (digitsOnly.length < 10) {
//       return 'Please enter a valid phone number';
//     }
//     return null;
//   }

//   String? _validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your password';
//     }
//     if (value.length < 6) {
//       return 'Password must be at least 6 characters';
//     }
//     return null;
//   }

//   void _validateFields() {
//     setState(() {
//       _phoneError = _validatePhone(_phoneController.text);
//       _passwordError = _validatePassword(_passwordController.text);
//     });
//   }

//   void _login() {
//     // Clear previous errors
//     setState(() {
//       _phoneError = null;
//       _passwordError = null;
//     });

//     // Validate all fields
//     _validateFields();

//     // Check if there are any errors
//     if (_phoneError != null || _passwordError != null) {
//       return;
//     }

//     // Call cubit login method
//     context.read<AuthCubit>().loginWithPhone(
//       phone: _phoneController.text.trim(),
//       password: _passwordController.text.trim(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<AuthCubit, AuthState>(
//       listener: (context, state) {
//         if (state is AuthAuthenticated) {
//           // Navigate to home on successful login
//           GoRouter.of(context).go(AppRouter.homeView);
//         } else if (state is AuthError) {
//           // Show error message
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(state.message),
//               backgroundColor: Colors.red,
//               duration: const Duration(seconds: 3),
//             ),
//           );
//         }
//       },
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 40),
//                   Text('Log in', style: Styles.style26Bold),
//                   const SizedBox(height: 30),
//                   Image.asset(
//                     'asset/icons/cake_icon.png',
//                     height: 120,
//                     width: 120,
//                   ),
//                   const SizedBox(height: 40),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Phone Number',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: _phoneController,
//                     keyboardType: TextInputType.phone,
//                     style: Styles.style16Medium,
//                     onChanged: (value) {
//                       if (_phoneError != null) {
//                         setState(() {
//                           _phoneError = _validatePhone(value);
//                         });
//                       }
//                     },
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: const Color(0xffF9FBFC),
//                       hintText: 'Enter your phone number',
//                       hintStyle: const TextStyle(color: Color(0xffA3A7AA)),
//                       prefixIcon: Icon(
//                         Icons.phone,
//                         color: _phoneError != null
//                             ? Colors.red
//                             : const Color(0xffA3A7AA),
//                       ),
//                       errorText: _phoneError,
//                       errorStyle: const TextStyle(
//                         color: Colors.red,
//                         fontSize: 12,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: _phoneError != null
//                             ? const BorderSide(color: Colors.red, width: 1)
//                             : BorderSide.none,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: _phoneError != null
//                               ? Colors.red
//                               : const Color(0xff778CEB),
//                           width: 2,
//                         ),
//                       ),
//                       errorBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Colors.red,
//                           width: 1,
//                         ),
//                       ),
//                       focusedErrorBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Colors.red,
//                           width: 2,
//                         ),
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 16,
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 30.h),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Password',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: _obscurePassword,
//                     style: Styles.style16Medium,
//                     onChanged: (value) {
//                       if (_passwordError != null) {
//                         setState(() {
//                           _passwordError = _validatePassword(value);
//                         });
//                       }
//                     },
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: const Color(0xffF9FBFC),
//                       hintText: 'Enter your password',
//                       hintStyle: const TextStyle(color: Color(0xffA3A7AA)),
//                       prefixIcon: Icon(
//                         Icons.lock,
//                         color: _passwordError != null
//                             ? Colors.red
//                             : const Color(0xffA3A7AA),
//                       ),
//                       suffixIcon: IconButton(
//                         color: const Color(0xffA3A7AA),
//                         icon: Icon(
//                           _obscurePassword
//                               ? Icons.visibility_off
//                               : Icons.visibility,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _obscurePassword = !_obscurePassword;
//                           });
//                         },
//                       ),
//                       errorText: _passwordError,
//                       errorStyle: const TextStyle(
//                         color: Colors.red,
//                         fontSize: 12,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: _passwordError != null
//                             ? const BorderSide(color: Colors.red, width: 1)
//                             : BorderSide.none,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: _passwordError != null
//                               ? Colors.red
//                               : const Color(0xff778CEB),
//                           width: 2,
//                         ),
//                       ),
//                       errorBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Colors.red,
//                           width: 1,
//                         ),
//                       ),
//                       focusedErrorBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Colors.red,
//                           width: 2,
//                         ),
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 16,
//                       ),
//                     ),
//                   ),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: () {
//                         // Navigate to forgot password
//                       },
//                       child: Text(
//                         'Forgot Password?',
//                         style: Styles.style16Bold.copyWith(
//                           color: const Color(0xff778CEB),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h),
//                   BlocBuilder<AuthCubit, AuthState>(
//                     builder: (context, state) {
//                       final isLoading = state is AuthLoading;
//                       return CustomButton(
//                         onPressed: isLoading ? () {} : _login,
//                         text: isLoading ? 'Loading...' : 'Login',
//                         width: double.infinity,
//                         height: 50,
//                         color: const Color(0xff778CEB),
//                         textStyle: Styles.style20WhiteMedium,
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Don\'t have an account? ',
//                         style: Styles.style14Bold.copyWith(
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           GoRouter.of(context).push(
//                             AppRouter.signupView,
//                             extra: context, // pass current context
//                           );
//                         },
//                         child: Text(
//                           'Sign Up',
//                           style: Styles.style14Bold.copyWith(
//                             color: const Color(0xff778CEB),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
