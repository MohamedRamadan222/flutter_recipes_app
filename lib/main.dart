import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_recipe/cubit/food_cubit.dart';
import 'package:food_recipe/data/food_api.dart';
import 'package:food_recipe/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FoodCubit(FoodApi()),
      child: MaterialApp(
        title: 'recipes App',
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      )
    );
  }
}
