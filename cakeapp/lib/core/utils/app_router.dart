import 'package:cakeapp/Core/network/api_service.dart';
import 'package:cakeapp/Features/about/presentation/views/about_view.dart';
import 'package:cakeapp/Features/auth/data/repos/auth_repo.dart';
import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_cubit.dart';
import 'package:cakeapp/Features/auth/presentation/views/Login_view.dart';
import 'package:cakeapp/Features/auth/presentation/views/signup_view.dart';
import 'package:cakeapp/Features/cart/presentation/views/cart_view.dart';
import 'package:cakeapp/Features/favourite/presentation/views/favourite_view.dart';
import 'package:cakeapp/Features/home/data/repos/dessert_repo.dart';
import 'package:cakeapp/Features/home/presentation/manager/cubit/dessert_cubit.dart';
import 'package:cakeapp/Features/home/presentation/views/home_view.dart';
import 'package:cakeapp/Features/home/presentation/views/itemDetials_View.dart';
import 'package:cakeapp/Features/onboarding/presentation/view/onboarding_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const onBoardingView = '/onBoardingView';
  static const homeView = '/homeView';
  static const itemDetialsView = '/itemDetialsView';
  static const cartView = '/cartView';
  static const favouriteView = '/favouriteView';
  static const loginView = '/loginView';
  static const signupView = '/signupView';
  static const aboutView = '/aboutView';

  static final router = GoRouter(
    initialLocation: onBoardingView,
    routes: [
      GoRoute(
        path: onBoardingView,
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: homeView,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              DessertCubit(dessertRepo: DessertRepo(apiService: ApiService())),
          child: const HomeView(),
        ),
      ),
      GoRoute(
        path: AppRouter.itemDetialsView,
        builder: (context, state) {
          final item = state.extra as Map<String, dynamic>;
          return ItemdetialsView(
            imagePath: item['imagePath'],
            productName: item['productName'],
            price: item['price'],
            quantity: item['quantity'],
            onAdd: item['onAdd'],
            onRemove: item['onRemove'],
            instuctions: item['instuctions'],
          );
        },
      ),
      GoRoute(path: cartView, builder: (context, state) => const CartView()),
      GoRoute(
        path: favouriteView,
        builder: (context, state) => const FavouriteView(),
      ),
      GoRoute(path: aboutView, builder: (context, state) => const AboutView()),
      // GoRoute(
      //   path: loginView,
      //   builder: (context, state) => BlocProvider(
      //     create: (context) => AuthCubit(AuthRepo()),
      //     child: const LoginView(),
      //   ),
      // ),
      // GoRoute(
      //   path: AppRouter.signupView,
      //   builder: (context, state) => BlocProvider.value(
      //     value: BlocProvider.of<AuthCubit>(state.extra as BuildContext),
      //     child: const SignupView(),
      //   ),
      // ),
    ],
  );
}
