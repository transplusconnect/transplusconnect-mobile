import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import '../config/providers.dart';
import '../utils/app_color.dart';
import 'app_button.dart';
import 'app_text.dart';

class NoNetworkWidget extends ConsumerWidget {
  const NoNetworkWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        AlertDialog(
          content: SingleChildScrollView(
            child: Column(
              children: [
                Icon(
                  Icons.info_outlined,
                  size: 100,
                ),
                AppText(
                  "Aucune connexion internet",
                ),
              ],
            ),
          ),
          actions: [
            AppButton(
              height: 20.h,
              width: 40.w,
              child: AppText(
                "Réessayer",
              ),
              onPressed: () async {
                await ref
                    .read(connectionStateNotifier.notifier)
                    .getConnectionState();
                final connection = ref.watch(connectionStateNotifier);
                if (connection) {
                  context.pop();
                }
              },
            )
          ],
        ),
        Positioned(
          top: 35.h,
          right: 18.w,
          child: AppButton(
            onPressed: (){
              Navigator.pop(context);
            },
            shadow: false,
            width: 40,
            height: 40,
            borderColor: AppColors.orange700,
            backgroundColor: AppColors.orange700.withOpacity(0.3),
            child: Icon(
              Icons.close,
              color: AppColors.white100,
            ),
          ),
        ),
      ],
    );
  }
}

void checkInternetConnection(
    {required WidgetRef ref, required BuildContext context}) async {

  final connection = await ref.read(connectionStateNotifier.notifier).getConnectionState();
  // final connection = ref.read(connectionStateNotifier);

  // if (goUserIdProfile != null &&
  //     (await GetStorage().read(AppConstants.ACCESSTOKEN) != null)) {
  //   context.go("/user-profile", extra: {"userId": goUserIdProfile});
  //   goUserIdProfile = null;
  // }
  if (!connection) {
    WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) {
        showDialog(
          context: context,
          builder: (context) => NoNetworkWidget(),
        );
      },
    );
  }
}
