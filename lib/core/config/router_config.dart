import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/screens/auth/login_screen.dart';
import 'package:transplusconnect/screens/auth/mail_verification_screen.dart';
import 'package:transplusconnect/screens/auth/mail_verification_sucessfull_screen.dart';
import 'package:transplusconnect/screens/auth/register_screen.dart';
import 'package:transplusconnect/screens/auth/reset-password/forget_password_screen.dart';
import 'package:transplusconnect/screens/auth/reset-password/reset_password_screen.dart';
import 'package:transplusconnect/screens/home/deliveries_actives_temp_page.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';
import 'package:transplusconnect/screens/onboarding/onboarding_screen.dart';
import 'package:transplusconnect/screens/orders/order_details_page.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';
import 'package:transplusconnect/screens/splash_screen/splash_screen.dart';
import 'package:transplusconnect/screens/start_up_view.dart';

final myGoRouter = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: "/splash-screen",
  //navigatorKey: _rootNavigatorKey,
  routes: [
    ShellRoute(
      //navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return child;
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const StartUpView(),
          routes: [],
        ),
        GoRoute(
          path: AppRoute.tempRoute,
          builder:
              (context, state) => PopScope(
                onPopInvokedWithResult: (didPop, result) {
                  if (didPop) {
                    context.go('/');
                  }
                },
                child: DeliveriesActivesTempPage(),
              ),
        ),
        GoRoute(
          path: AppRoute.orderDetails,
          builder:
              (context, state) => PopScope(
                onPopInvokedWithResult: (didPop, result) {
                  if (didPop) {
                    context.go('/');
                  }
                },
                child: OrderDetailsPage(
                  deliveryState: (state.extra as DeliveryState),
                ),
              ),
        ),

        /*GoRoute(
        path: '/login',
        builder: (context, state) => const LoginRegisterScreen(),
      ),*/
        GoRoute(
          path: '/splash-screen',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/choose-role',
          builder: (context, state) => const ChooseRoleScreen(),
        ),
        GoRoute(
          path: AppRoute.onBoarding,
          builder: (context, state) => OnboardingScreen(),
        ),
        GoRoute(
          path: AppRoute.register,
          builder: (context, state) => RegisterScreen(),
        ),
        GoRoute(
          path: AppRoute.mailVerification,
          builder:
              (context, state) => MailVerificationScreen(
                isPasswordForget: (state.extra as bool? ?? false),
              ),
        ),
        GoRoute(
          path: AppRoute.mailVerificationSuccess,
          builder: (context, state) => MailVerificationSucessfullScreen(),
        ),
        GoRoute(
          path: AppRoute.login,
          builder: (context, state) => LoginScreen(),
        ),
        GoRoute(
          path: AppRoute.forgetPassword,
          builder: (context, state) => ForgetPasswordScreen(),
        ),
        GoRoute(
          path: AppRoute.resetPassword,
          builder: (context, state) => ResetPasswordScreen(),
        ),
      ],
    ),
  ],
  /*redirect: (context, state) async {
    if (state.uri.path == AppRoute.orderDetails ||
        state.uri.path == AppRoute.tempRoute) {
      return AppRoute.startUpView;
    }
    return null;
  },*/
);
