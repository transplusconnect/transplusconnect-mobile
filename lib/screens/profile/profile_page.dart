import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/user_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/widgets/circula_app_bar_botton.dart';
import '../../gen/assets.gen.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = AppLocalizations.of(context)!;
    final user = ref.watch(userStateNotifier);

    return Scaffold(
      backgroundColor: AppColors.white500,
      appBar: AppBar(
        title: AppText(
          AppLocalizations.of(context)!.profile,
          size: 20,
          weight: FontWeight.w600,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircularAppBarBotton(
              iconSvg: Assets.svgs.notification,
              onTap: () {
                context.go(AppRoute.notifications);
              },
            ),
          ),
        ],
      ),
      body: user !=null?SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 5.w,
            vertical: 3.h,
          ).copyWith(top: 0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Email
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           SizedBox(
                             height: 55,
                              width: 55,
                             child: Stack(
                               children: [
                                 GestureDetector(
                                   onTap:(){
                                     if(user.avatar!=null){
                                       // show Image in full screen
                                        showDialog(
                                          context: context,
                                          builder: (context) => Stack(
                                            children: [
                                              Container(
                                                height: 100.h,
                                                width: 100.w,
                                                color: AppColors.orange700,
                                                child: InteractiveViewer(child: Image.network(user.avatar)),
                                              ),
                                              Positioned(
                                                top: 10,
                                                right: 10,
                                                child: GestureDetector(
                                                  onTap: () {
                                                    context.pop();
                                                  },
                                                  child: CircleAvatar(
                                                    backgroundColor: AppColors.white50,
                                                    child: Icon(Icons.close, color: AppColors.orange700,),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                     }
                                   },
                                   child: ClipRRect(
                                     borderRadius: BorderRadius.circular(25),
                                     child:user.avatar!=null? Image.network(user.avatar, fit: BoxFit.cover,): Image.asset(
                                       Assets.images.avatar.path,
                                       height: 55,
                                       width: 55,
                                       fit: BoxFit.cover,
                                     ),
                                   ),
                                 ),
                                    Positioned(
                                      bottom: 2,
                                      right: 0,
                                      child: GestureDetector(
                                        onTap: () {
                                          // first ask if the want to use camera directly or choose image from gallery
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: AppText(
                                                appLocalizations.chooseImage,
                                                size: 18,
                                                weight: FontWeight.bold,
                                              ),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  ListTile(
                                                    leading: Icon(Icons.camera_alt),
                                                    title: AppText(appLocalizations.useCamera),
                                                    onTap: () {
                                                      context.pop();
                                                      pickImageFromCamera(ref, user, ImageSource.camera);
                                                    },
                                                    ),

                                                  ListTile(
                                                      leading: Icon(Icons.photo_library),
                                                      title: AppText(appLocalizations.chooseFromGallery),
                                                      onTap: () {
                                                        context.pop();
                                                        pickImageFromCamera(ref, user, ImageSource.gallery);
                                                      }),

                                                ]),
                                                 ));

                                        },
                                        child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                            color: AppColors.orange700,
                                            shape: BoxShape.circle,

                                          ),
                                          child: Icon(
                                            Icons.camera_alt_outlined,
                                            size: 12,
                                            color: AppColors.white50,
                                          ),
                                        ),
                                      ),
                                    ),
                               ],
                             ),
                           ),
                            SizedBox(width: 2.w),
                          // Email
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  "${user.firstName} ${user.lastName}",
                                  weight: FontWeight.bold,
                                  size: 14,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                AppText(user.email,overflow: TextOverflow.ellipsis,maxLines: 1,),
                                ],),
                          ),
                      
                            ],
                          ),
                    ),
                    SizedBox(width: 2.w,),
                    AppButton(
                      onPressed: () {
                        context.go(AppRoute.userInfos);
                      },
                      backgroundColor: AppColors.white50,
                      borderColor: AppColors.orange700,
                      width: 80,
                      height: 35,
                      child: AppText(
                        AppLocalizations.of(context)!.edit,
                        color: AppColors.orange700,
                        size: 11,
                        weight: FontWeight.bold,
                      ),
                    ),
                  ]),


                if (!isDriver)
                  Container(
                    height: 150,
                    margin: EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: AppColors.white50,
                      border: Border.all(color: AppColors.black50),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 12,
                            ),
                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  appLocalizations.appSlogan,
                                  weight: FontWeight.w700,
                                  size: 13,
                                ),

                                //
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 10,
                                    bottom: 8,
                                  ),
                                  child: AppText(
                                    appLocalizations.promoStarter(30),
                                    size: 9,
                                  ),
                                ),

                                //
                                SizedBox(
                                  height: 30,
                                  width: 90,
                                  child: AppButton(
                                    backgroundColor:
                                        AppColors.orange700,
                                    onPressed: () {},
                                    child: AppText(
                                      appLocalizations.get,
                                      color: AppColors.white50,
                                      weight: FontWeight.w700,
                                      size: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: Assets.images.boxes.provider(),
                                fit: BoxFit.cover,
                                alignment: Alignment.centerLeft,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 2.h),

                ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () {
                    context.go(AppRoute.userInfos);
                  },
                  leading: Assets.svgs.profile.svg(),
                  title: AppText(
                    appLocalizations.user_info,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Assets.svgs.carIcon.svg(),
                  title: AppText(
                    appLocalizations.myOrders,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                  onTap: (){
                    ref.read(pageStateProvider.notifier).state = 1;
                  },
                ),

                // paiement
                /*ListTile(
                  onTap: () {
                    context.go(AppRoute.payment);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Assets.svgs.portefolio.svg(),
                  title: AppText(
                    appLocalizations.payment,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                ),*/


                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Assets.svgs.notification.svg(),
                  title: AppText(
                    appLocalizations.myNotifications,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                  onTap: (){
                    context.go(AppRoute.notifications);
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.help_outline_rounded),
                  title: AppText(
                    appLocalizations.support,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                  onTap: () {
                    launchUrl(
                      Uri.parse("https://transplusconnect.fr/contact/"),
                      mode: LaunchMode.externalApplication,
                    );
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.privacy_tip_outlined),
                  title: AppText(
                    appLocalizations.privacyPolicy,
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                  trailing: Assets.svgs.arrowRight.svg(
                    colorFilter: ColorFilter.mode(
                      AppColors.orange700,
                      BlendMode.srcIn,
                    ),
                  ),
                  onTap: () {
                    logd("text");
                    context.go(AppRoute.privacyPolicy);
                  },
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 15, bottom: 100),
                  child: ListTile(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder:
                            (context) => AlertDialog(
                              title: AppText(
                                appLocalizations.logout,
                                size: 18,
                                weight: FontWeight.bold,
                              ),
                              content: AppText(
                                appLocalizations.logoutMsg,
                              ),
                              actions: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 10,
                                  ),
                                  child: AppButton(
                                    onPressed: () {
                                      context.pop();
                                    },
                                    title: (appLocalizations.cancel),
                                  ),
                                ),
                                AppButton(
                                  onPressed: () async {
                                    await GetStorage().erase();
                                    if (context.mounted) {
                                      context.pop();
                                      context.go(AppRoute.login);
                                    }
                                  },
                                  title:
                                      (appLocalizations.disconnexion),
                                ),
                              ],
                            ),
                      );
                    },
                    contentPadding: EdgeInsets.zero,
                    leading: Assets.svgs.logout.svg(),
                    title: AppText(
                      appLocalizations.logout,
                      size: 16,
                      weight: FontWeight.w600,
                    ),
                    trailing: Assets.svgs.arrowRight.svg(
                      colorFilter: ColorFilter.mode(
                        AppColors.orange700,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ):Center(child: CircularProgressIndicator(),),

    );
  }



  pickImageFromCamera(WidgetRef ref,UserModel user, ImageSource source) async {
    Loading.show("${AppLocalizations.of(ref.context)!.inProgess}...");
    // Implement camera image picking logic here
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(
      source: source,
      imageQuality: 50,
    );
    if (image != null) {
      final user_Controller = ref.read(userController);

      /// upload to firebase storage
      final imageUrl = await  uploadFileToFirebaseStorage(File(image.path),"profile_images");

      Map<String,dynamic> data= {
        "first_name": user.firstName,
        "last_name": user.lastName,
        "email": user.email,
        "phone_number": user.phoneNumber,
        "avatar": imageUrl,
      };

      logd(data);
      FetchData f = await user_Controller.changeUserInfos(data, user.id);

      if (f.data != null) {
        ref.read(userStateNotifier.notifier).getUserInfo();
        Loading.dismiss();
        if(!ref.context.mounted) return;
        Loading.toast(text: AppLocalizations.of(ref.context)!.profileUpdated,isSuccess: true);
      } else {
        logd("Error updating profile: ${f.error}");
      }

      logd("Image picked: ${image.path}");
      // You can now use the image path to upload or display it
    } else {
      logd("No image selected.");
    }
    Loading.dismiss();

  }

}
