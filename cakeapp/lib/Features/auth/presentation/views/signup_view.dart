// // ignore_for_file: avoid_print

// import 'package:cakeapp/Core/utils/app_router.dart';
// import 'package:cakeapp/Core/utils/styles2.dart';
// import 'package:cakeapp/Core/widgets/CustomButton2.dart';
// import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_cubit.dart';
// import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';

// class SignupView extends StatefulWidget {
//   const SignupView({super.key});

//   @override
//   State<SignupView> createState() => _SignupViewState();
// }

// class _SignupViewState extends State<SignupView> {
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   final TextEditingController _nameController = TextEditingController();

//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;

//   // Error messages
//   String? _nameError;
//   String? _phoneError;
//   String? _passwordError;
//   String? _confirmPasswordError;

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     _nameController.dispose();
//     super.dispose();
//   }

//   String? _validateName(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your name';
//     }
//     if (value.length < 2) {
//       return 'Name must be at least 2 characters';
//     }
//     return null;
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

//   String? _validateConfirmPassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please confirm your password';
//     }
//     if (value != _passwordController.text) {
//       return 'Passwords do not match';
//     }
//     return null;
//   }

//   void _validateFields() {
//     setState(() {
//       _nameError = _validateName(_nameController.text);
//       _phoneError = _validatePhone(_phoneController.text);
//       _passwordError = _validatePassword(_passwordController.text);
//       _confirmPasswordError = _validateConfirmPassword(
//         _confirmPasswordController.text,
//       );
//     });
//   }

//   void _signup() {
//     // Clear previous errors
//     setState(() {
//       _nameError = null;
//       _phoneError = null;
//       _passwordError = null;
//       _confirmPasswordError = null;
//     });

//     // Validate all fields
//     _validateFields();

//     // Check if there are any errors
//     if (_nameError != null ||
//         _phoneError != null ||
//         _passwordError != null ||
//         _confirmPasswordError != null) {
//       return;
//     }

//     // Call cubit signup method
//     context.read<AuthCubit>().signupWithPhone(
//       name: _nameController.text.trim(),
//       phone: _phoneController.text.trim(),
//       password: _passwordController.text.trim(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<AuthCubit, AuthState>(
//       listener: (context, state) {
//         if (state is AuthAuthenticated) {
//           // Show success message
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('Account created successfully!'),
//               backgroundColor: Colors.green,
//               duration: Duration(seconds: 2),
//             ),
//           );
//           // Navigate to home on successful signup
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
//               padding: EdgeInsets.symmetric(horizontal: 24.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SizedBox(height: 40.h),
//                   Text('Sign Up', style: Styles.style26Bold),
//                   SizedBox(height: 30.h),
//                   Text(
//                     'Create your account',
//                     style: Styles.style20Medium,
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 30.h),

//                   // Name Field
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Full Name',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
//                   TextField(
//                     controller: _nameController,
//                     keyboardType: TextInputType.name,
//                     style: Styles.style16Medium,
//                     onChanged: (value) {
//                       if (_nameError != null) {
//                         setState(() {
//                           _nameError = _validateName(value);
//                         });
//                       }
//                     },
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: const Color(0xffF9FBFC),
//                       hintText: 'Enter your full name',
//                       hintStyle: const TextStyle(color: Color(0xffA3A7AA)),
//                       prefixIcon: Icon(
//                         Icons.person,
//                         color: _nameError != null
//                             ? Colors.red
//                             : const Color(0xffA3A7AA),
//                       ),
//                       errorText: _nameError,
//                       errorStyle: const TextStyle(
//                         color: Colors.red,
//                         fontSize: 12,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: _nameError != null
//                             ? const BorderSide(color: Colors.red, width: 1)
//                             : BorderSide.none,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: _nameError != null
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
//                   SizedBox(height: 20.h),

//                   // Phone Number Field
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Phone Number',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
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
//                   SizedBox(height: 20.h),

//                   // Password Field
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Password',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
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
//                       // Also revalidate confirm password if it has been filled
//                       if (_confirmPasswordController.text.isNotEmpty &&
//                           _confirmPasswordError != null) {
//                         setState(() {
//                           _confirmPasswordError = _validateConfirmPassword(
//                             _confirmPasswordController.text,
//                           );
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
//                   SizedBox(height: 20.h),

//                   // Confirm Password Field
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Confirm Password',
//                       style: Styles.style20Medium.copyWith(fontSize: 16.sp),
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
//                   TextField(
//                     controller: _confirmPasswordController,
//                     obscureText: _obscureConfirmPassword,
//                     style: Styles.style16Medium,
//                     onChanged: (value) {
//                       if (_confirmPasswordError != null) {
//                         setState(() {
//                           _confirmPasswordError = _validateConfirmPassword(
//                             value,
//                           );
//                         });
//                       }
//                     },
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: const Color(0xffF9FBFC),
//                       hintText: 'Confirm your password',
//                       hintStyle: const TextStyle(color: Color(0xffA3A7AA)),
//                       prefixIcon: Icon(
//                         Icons.lock,
//                         color: _confirmPasswordError != null
//                             ? Colors.red
//                             : const Color(0xffA3A7AA),
//                       ),
//                       suffixIcon: IconButton(
//                         color: const Color(0xffA3A7AA),
//                         icon: Icon(
//                           _obscureConfirmPassword
//                               ? Icons.visibility_off
//                               : Icons.visibility,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _obscureConfirmPassword = !_obscureConfirmPassword;
//                           });
//                         },
//                       ),
//                       errorText: _confirmPasswordError,
//                       errorStyle: const TextStyle(
//                         color: Colors.red,
//                         fontSize: 12,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: _confirmPasswordError != null
//                             ? const BorderSide(color: Colors.red, width: 1)
//                             : BorderSide.none,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide(
//                           color: _confirmPasswordError != null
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

//                   BlocBuilder<AuthCubit, AuthState>(
//                     builder: (context, state) {
//                       final isLoading = state is AuthLoading;
//                       return CustomButton(
//                         onPressed: isLoading ? () {} : _signup,
//                         text: isLoading ? 'Creating Account...' : 'Sign Up',
//                         width: double.infinity,
//                         height: 50.h,
//                         color: const Color(0xff778CEB),
//                         textStyle: Styles.style20WhiteMedium,
//                       );
//                     },
//                   ),
//                   SizedBox(height: 30.h),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Already have an account? ',
//                         style: Styles.style14Bold.copyWith(
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () =>
//                             GoRouter.of(context).go(AppRouter.loginView),
//                         child: Text(
//                           'Login',
//                           style: Styles.style14Bold.copyWith(
//                             color: const Color(0xff778CEB),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20.h),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
