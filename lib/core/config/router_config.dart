

import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/screens/Role_Choosig/choose_role.dart';
import 'package:transplusconnect/screens/splash_screen/splash_screen.dart';

import '../../screens/home/home_screen.dart';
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
              builder: (context, state) => const HomeScreen(),
              routes: []),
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
    ]

    )
    ],
   /* redirect: (context, state) async {
      if (state.uri.path == '/forgot-password' ||
          state.uri.path == "/verify-code" ||
          state.uri.path == "/reset-password" ||
          state.uri.path == "/social-auth" ||
          state.uri.path == "/splash-screen" ||
      state.uri.path == "/choose-role"
      ) {
        return null;
      } else {
        return GetStorage().read(AppConstants.ACCESSTOKEN) == null
            ? "/login"
            : null;
      }
    }*/
    );
