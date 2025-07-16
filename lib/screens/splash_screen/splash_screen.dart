import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/user_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../core/config/notification_config.dart';
import '../../core/utils/app_constants.dart';
import '../../core/utils/app_func.dart';
import '../../core/utils/storage_manager.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  late final NotificationService notificationService;

  @override
  void initState() {
    super.initState();
    notificationService = NotificationService();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await notificationService.initInfo().then((v) {
          logd("Initionalized successfully");
        });
        final token = await NotificationService.getToken();
        if (token != null) {
          await StorageManager.saveStringValue(AppConstants.FCMTOKEN, token);
        }
        logd(":::::::TOKEN:::::: $token");

        String? accessToken = GetStorage().read(AppConstants.ACCESSTOKEN);

        logd("access token :$accessToken");
        if (accessToken != null) {
          final user_controller = ref.read(userController);

          FetchData f = await user_controller.getUserInfo();

          if (f.data != null) {
            UserModel user = UserModel.fromJson(f.data);
            ref.read(userStateNotifier.notifier).initState(user);
            if (user.role == 'Driver') {
              setState(() {
                isDriver = true;
              });
            }else{
              setState(() {
                isDriver = false;
              });
            }
            if (!mounted) return;
            if(user.role == "Driver" && user.isDocumentsSent == 0){
              context.go(AppRoute.driverAuthBegin);
            } else{
              context.go(AppRoute.startUpView);
            }
          } else if (f.error == "Unauthenticated") {
            if (!mounted) return;
            context.go(AppRoute.login);
          }
        } else {
          if (!mounted) return;
          context.go(AppRoute.chooseRole);
        }
      } catch (e) {
        logd("Error in splash screen initialization: $e");
        // Handle error appropriately
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orange700,
      body: Center(
        child: Image.asset("assets/icons/Logo.png", height: 200, width: 200),
      ),
    );
  }
}
