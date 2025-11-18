import 'package:cakeapp/Features/home/presentation/manager/cubit/dessert_cubit.dart';
import 'package:cakeapp/Features/home/presentation/widgets/row_navbar.dart';
import 'package:cakeapp/Features/home/presentation/widgets/CakeCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryGridSection extends StatefulWidget {
  const CategoryGridSection({super.key});

  @override
  State<CategoryGridSection> createState() => _CategoryGridSectionState();
}

class _CategoryGridSectionState extends State<CategoryGridSection> {
  int selectedIndex = 0;

  final List<String> categories = ['cake', 'donut', 'cookies'];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DessertCubit>().getDesserts(
        keyword: categories[selectedIndex],
      );
    });
  }

  void onCategoryChanged(int index) {
    setState(() {
      selectedIndex = index;
    });
    // Fetch API data for selected category
    BlocProvider.of<DessertCubit>(
      context,
    ).getDesserts(keyword: categories[index]);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DessertCubit, DessertState>(
      builder: (context, state) {
        if (state is DessertLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is DessertSuccess) {
          final desserts = state.dessetModel;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Top Navigation (Cake / Donut / Cookies)
              RowNavbar(
                selectedIndex: selectedIndex,
                onCategorySelected: onCategoryChanged,
              ),
              SizedBox(height: 20.h),

              // 🔹 Grid of desserts
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                //physics: const BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16.h,
                  crossAxisSpacing: 16.w,
                  childAspectRatio: 0.8,
                ),
                itemCount: desserts.length,
                itemBuilder: (context, index) {
                  final dessert = desserts[index];
                  return CakeCard(
                    image:
                        dessert.strMealThumb ?? 'asset/images/cake_hoem.png',
                    name: dessert.strMeal ?? 'Choclate Cake',
                    price: '\$15',
                    instuctions:
                        dessert.strInstructions ??
                        'No description yet', // API doesn’t return a price
                  );
                },
              ),
            ],
          );
        } else if (state is DessertFailure) {
          return Center(
            child: Text(
              state.errMessage,
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else {
          return const Center(child: Text('Select a dessert to get started!'));
        }
      },
    );
  }
}
