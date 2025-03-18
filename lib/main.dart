

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sizer/sizer.dart';

import 'core/config/router_config.dart';
import 'core/utils/app_color.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  runApp(
    ProviderScope(overrides: [
    ], child: const MyApp()),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Sizer(builder: (context, orientation, deviceType) {
      return MaterialApp.router(
        title: "TransPlusConnect",
        debugShowCheckedModeBanner: false,

        theme:ThemeData(
            primarySwatch: AppColors.customOrange,
            colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.customOrange
            ),
            useMaterial3: true
        ),
        routerConfig: myGoRouter,
        builder: FToastBuilder(),

      );
    });
  }
}
