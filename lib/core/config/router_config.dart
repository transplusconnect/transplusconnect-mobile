import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/models/notification_model.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/screens/auth/login_screen.dart';
import 'package:transplusconnect/screens/auth/mail_verification_screen.dart';
import 'package:transplusconnect/screens/auth/mail_verification_sucessfull_screen.dart';
import 'package:transplusconnect/screens/auth/register_screen.dart';
import 'package:transplusconnect/screens/auth/reset-password/forget_password_screen.dart';
import 'package:transplusconnect/screens/auth/reset-password/reset_password_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_begin_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_docs_car_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_docs_id_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_docs_pro_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_infos_bank_screen.dart';
import 'package:transplusconnect/screens/driver-auth/driver_auth_state_screen.dart';
import 'package:transplusconnect/screens/driver-home/driver_home_screen.dart';
import 'package:transplusconnect/screens/home/deliveries_actives_temp_page.dart';
import 'package:transplusconnect/screens/notifications/notification_details_page.dart';
import 'package:transplusconnect/screens/notifications/notifications_page.dart';
import 'package:transplusconnect/screens/notifications/widgets/notification_item.dart';
import 'package:transplusconnect/screens/onboarding/onboarding_screen.dart';
import 'package:transplusconnect/screens/payment/payment_page.dart';
import 'package:transplusconnect/screens/privacy_termes/privacy_policy_screen.dart';
import 'package:transplusconnect/screens/privacy_termes/termes_and_condition_screen.dart';
import 'package:transplusconnect/screens/profile/user_infos_page.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';
import 'package:transplusconnect/screens/splash_screen/splash_screen.dart';
import 'package:transplusconnect/screens/start_up_view.dart';

import '../../screens/home/widgets/delivery_widget.dart';
import '../../screens/orders/create_order.dart';
import '../../screens/orders/order_creation_success.dart';
import '../../screens/orders/order_details_page.dart';
import '../utils/app_constants.dart';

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
          routes: [
            GoRoute(
              path: AppRoute.notifications.substring(1),
              builder: (context, state) => NotificationsPage(),
              routes: [
                GoRoute(
                  path: 'details',
                  builder:
                      (context, state) => NotificationDetailsPage(
                        notification: state.extra as NotificationModel ,
                      ),
                ),
              ],
            ),

            GoRoute(
              path: AppRoute.tempRoute.substring(1),
              builder: (context, state) => DeliveriesActivesTempPage(),
            ),
            GoRoute(
              path: AppRoute.orderDetails.substring(1),
              builder:
                  (context, state) => OrderDetailsPage(
                    order: (state.extra as OrderModel),
                  ),
            ),

            GoRoute(
              path: AppRoute.createOrder.substring(1),
              builder: (context, state) => CreateOrder(),
            ),
            GoRoute(
              path: AppRoute.successfulOrder.substring(1),
              builder: (context, state) {
                final data = state.extra as Map<String, dynamic>;
                return SuccessfulOrderCreation(data: data,);
              },
            ),
            GoRoute(
              path: AppRoute.tempRoute.substring(1),
              builder: (context, state) => DeliveriesActivesTempPage(),
            ),
            GoRoute(
              path: AppRoute.payment.substring(1),
              builder: (context, state) => PaymentPage(),
            ),
            GoRoute(
              path: AppRoute.userInfos.substring(1),
              builder: (context, state) => UserInfosPage(),
            ),
            GoRoute(
              path: AppRoute.privacyPolicy.substring(1),
              builder: (context, state) => PrivacyPolicyScreen(),
            ),
            GoRoute(
              path: AppRoute.termsAndConditions.substring(1),
              builder: (context, state) => TermesAndConditionScreen(),
            ),
          ],
        ),

        // add post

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
          routes: [
            GoRoute(
            path: AppRoute.privacyPolicy.substring(1),
            builder: (context, state) => PrivacyPolicyScreen(),
            ),
            GoRoute(
              path: AppRoute.termsAndConditions.substring(1),
              builder: (context, state) => TermesAndConditionScreen(),
            ),
          ]
        ),
        GoRoute(
          path: AppRoute.mailVerification,
          builder:
              (context, state) => MailVerificationScreen(
                params: state.extra as Map<String, dynamic>,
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
          builder:
              (context, state) => ResetPasswordScreen(
                params: state.extra as Map<String, dynamic>,
              ),
        ),

        // Driver Auth
        GoRoute(
          path: AppRoute.driverAuthBegin,
          builder: (context, state) => DriverAuthBeginScreen(),
        ),
        GoRoute(
          path: AppRoute.driverAuthDocsCar,
          builder: (context, state) => DriverAuthDocsCarScreen(),
        ),
        GoRoute(
          path: AppRoute.driverAuthDocsID,
          builder: (context, state) => DriverAuthDocsIdScreen(),
        ),
        GoRoute(
          path: AppRoute.driverAuthDocsPro,
          builder: (context, state) => DriverAuthDocsProScreen(),
        ),
        GoRoute(
          path: AppRoute.driverAuthInfosBank,
          builder: (context, state) => DriverAuthInfosBankScreen(),
        ),
        GoRoute(
          path: AppRoute.driverAuthState,
          builder: (context, state) => DriverAuthStateScreen(),
        ),
        GoRoute(
            path: AppRoute.driverHomeScreen,
          builder: (context,state)=>DriverHomeScreen()
        )
      ],
    ),
  ],
  redirect: (context, state) async {
    if (state.uri.path == '/forgot-password' ||
        state.uri.path == "/verify-code" ||
        state.uri.path == "/reset-password" ||
        state.uri.path == "/social-auth" ||
        state.uri.path == "/splash-screen" ||
        state.uri.path == "/choose-role" ||
        state.uri.path == "/register" ||
        state.uri.path == "/onboarding" ||
        state.uri.path == "/mail-verification" ||
        state.uri.path == "/register/privacy-policy" ||
        state.uri.path == "/register/terms-and-conditions"
    ) {
      return null;
    } else {
      return GetStorage().read(AppConstants.ACCESSTOKEN) == null
          ? "/login"
          : null;
    }
  },
);
