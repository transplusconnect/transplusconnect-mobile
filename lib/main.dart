import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/gen/fonts.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/config/router_config.dart';
import 'core/utils/app_color.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  await dotenv.load(fileName: ".env");
  Stripe.publishableKey = 'pk_test_51LiLwTIrR1vC02aymN1PAiqHSchffXw9aNo9YKJIahVvflX0H8E7mnVeRY0BMNAPsfYgFHO6LNIiliCUa84vAQb500l3pBMaoF';

  await Stripe.instance.applySettings();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ProviderScope(overrides: [], child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp.router(
          title: "TransPlusConnect",
          debugShowCheckedModeBanner: false,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: const Locale('fr'),
          theme: ThemeData(
            fontFamily: FontFamily.figtree,
            inputDecorationTheme: InputDecorationTheme(
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              hintStyle: TextStyle(
                fontFamily: FontFamily.figtree,
                fontSize: 16,
                color: AppColors.black300,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.black100),
              ),
            ),
            primarySwatch: AppColors.customOrange,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.customOrange,
            ),
            useMaterial3: true,
          ),
          routerConfig: myGoRouter,
          builder: EasyLoading.init(),
        );
      },
    );
  }
}
