import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholar_shopping_app_opt/features/splash/presentation/manager/splash_cubit/splash_cubit.dart';
import 'package:scholar_shopping_app_opt/features/splash/presentation/widgets/splash_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..getStarted(),
      child: Scaffold(backgroundColor: Colors.blue, body: SplashBody()),
    );
  }
}
