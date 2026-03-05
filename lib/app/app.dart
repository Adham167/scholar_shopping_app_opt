import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:scholar_shopping_app_opt/app/router/app_router.dart';
import 'package:scholar_shopping_app_opt/app/theme/light_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: LightTheme.theme,
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
      routerConfig: AppRouter.router,
    );
  }
}
