import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class UserInfosPage extends ConsumerStatefulWidget {
  const UserInfosPage({super.key});

  @override
  ConsumerState<UserInfosPage> createState() => _UserInfosPageState();
}

class _UserInfosPageState extends ConsumerState<UserInfosPage> {
  final _key = GlobalKey<FormBuilderState>();
  final _oldpasskey = GlobalKey<FormBuilderState>();
  Map<String, dynamic> userInfosChanged = {};
  // final _firstnameController = TextEditingController();
  // final _lastnameController = TextEditingController();
  // final _emailAddressController = TextEditingController();
  // final _phoneNumberController = TextEditingController();

  bool loadingSave = false;

  bool isVisible = false;
  bool isConfirmVisible = false;
  bool isOldPasswordVisible = false;
  final _passwordController = TextEditingController();
  final _passwordConfirmationController = TextEditingController();
  final _oldPasswordController = TextEditingController();

  changeUserInfos(Map<String, dynamic> data) async {
    setState(() {
      loadingSave = true;
    });
    final user = ref.read(userController);
    FetchData f = await user.changeUserInfos(data);

    logd(f.error);
    if (f.data != null) {
      await ref.read(userStateNotifier.notifier).getUserInfo();
      setState(() {
        loadingSave = false;
      });
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.userInfosChangeSuccessfull,
        isSuccess: true,
      );
      context.go(AppRoute.startUpView);
    } else {
      setState(() {
        loadingSave = false;
      });
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.errorOccurred,
        isSuccess: false,
      );
    }
  }

  void changePassword() async {
    final user = ref.read(userController);
    Loading.show("En cours...");
    FetchData f = await user.changePassword(_oldPasswordController.text.trim(), _passwordConfirmationController.text.trim());
    Loading.dismiss();
    if (f.data!=null){
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.userInfosChangeSuccessfull,
        isSuccess: true,
      );
    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isSuccess: false, isAlert: true);
    }
  }

  void deleteAccount() async {
    final user = ref.read(userController);
    Loading.show("En cours...");
    FetchData f = await user.deleteAccount();
    Loading.dismiss();
    if (f.data!=null){
      if (!mounted) return;
      StorageManager.clear();
      context.go(AppRoute.chooseRole);
      Loading.toast(
        text: "Compte supprimé avec succès",
        isSuccess: true,
      );
    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isSuccess: false, isAlert: true);
    }
  }


  void passwordChangeDialog() async {
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: AppText("Changement de mot de passe"),
      content: Center(
        child: Column(
          children: [
            AppText("Voulez vous vraiement changer vôtre mot de passe"),
            SizedBox(height: 2.h,),
            FormBuilder(
                key: _oldpasskey,
                child:  FormBuilderTextField(
                  controller: _passwordConfirmationController,
                  name: 'oldPassword',
                  validator: FormBuilderValidators.password(
                    minLength: 6,
                    errorText: AppLocalizations.of(context)!.enterValidPassword,
                  ),
                  obscureText: !isOldPasswordVisible,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  textCapitalization: TextCapitalization.none,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.of(context)!.password,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isOldPasswordVisible = !isOldPasswordVisible;
                        });
                      },
                      icon:
                      isOldPasswordVisible
                          ? Assets.svgs.see.svg()
                          : Assets.svgs.notSee.svg(),
                    ),
                  ),
                ),
            ),
          ],
        ),
      ),
      actions: [
        AppButton(onPressed: (){
          if(_oldpasskey.currentState!.validate()){
            changePassword();
          }
        },
          backgroundColor: Colors.white,
          borderColor: AppColors.orange700,
          child: AppText(
            "Oui",
            color: AppColors.orange700,
            size: 16,
            weight: FontWeight.w600,
          ),
        ),

        AppButton(onPressed: (){
          Navigator.pop(context);
        },
          title: "Non",
        )
      ],

    ));
  }

  void deleteAccountDialog() async {
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: AppText("Suppression de compte"),
      content: AppText("Voulez-vous vraiment supprimer votre compte: cette action est irréversible"),
      actions: [
        AppButton(onPressed: ()=>{
          deleteAccount()
        },
        backgroundColor: Colors.white,
        borderColor: AppColors.orange700,
        child: AppText(
            "Oui",
            color: AppColors.orange700,
            size: 16,
            weight: FontWeight.w600

          ),
        ),
        AppButton(onPressed: ()=>{
          Navigator.pop(context),
        },
        title: "Non",
        )
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final userModel = ref.watch(userStateNotifier);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.startUpView);
            },
          ),
        ),
        title: Text(
          appLocalizations.user_info,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),
      body:
          userModel == null
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: FormBuilder(
                    key: _key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    appLocalizations.name,
                                    weight: FontWeight.w600,
                                    size: 14,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 5,
                                      bottom: 8,
                                    ),
                                    child: FormBuilderTextField(
                                      name: 'name',
                                      initialValue: userModel.lastName,
                                      onChanged: (value) {
                                        if (value == null) return;
                                        userInfosChanged['last_name'] = value;
                                      },
                                      validator: FormBuilderValidators.lastName(
                                        errorText: appLocalizations.required,
                                      ),
                                      keyboardType: TextInputType.name,
                                      textInputAction: TextInputAction.next,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        hintText: appLocalizations.name,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 20),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    appLocalizations.firstNameS,
                                    weight: FontWeight.w600,
                                    size: 14,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 5,
                                      bottom: 8,
                                    ),
                                    child: FormBuilderTextField(
                                      initialValue: userModel.firstName,
                                      name: 'firstNameS',
                                      onChanged: (value) {
                                        if (value == null) return;
                                        userInfosChanged['first_name'] = value;
                                      },
                                      validator: FormBuilderValidators.required(
                                        errorText: appLocalizations.required,
                                      ),
                                      keyboardType: TextInputType.name,
                                      textInputAction: TextInputAction.next,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      decoration: InputDecoration(
                                        hintText: appLocalizations.firstNameS,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        AppText(
                          appLocalizations.email,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 5, bottom: 8),
                          child: FormBuilderTextField(
                            initialValue: userModel.email,
                            name: 'email',
                            onChanged: (value) {
                              if (value == null) return;
                              userInfosChanged['email'] = value;
                            },
                            validator: FormBuilderValidators.email(
                              errorText:
                                  AppLocalizations.of(context)!.enterValidEmail,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.none,
                            decoration: InputDecoration(
                              hintText: appLocalizations.email,
                            ),
                          ),
                        ),

                        AppText(
                          appLocalizations.phone,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 5, bottom: 16),
                          child: FormBuilderTextField(
                            initialValue: userModel.phoneNumber,
                            name: 'phone',
                            onChanged: (value) {
                              if (value == null) return;
                              userInfosChanged['phone_number'] = value;
                            },
                            validator: FormBuilderValidators.phoneNumber(
                              errorText: appLocalizations.enterValidPhone,
                            ),
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              hintText: appLocalizations.phoneNumber,
                            ),
                          ),
                        ),

                        AppButton(
                          onPressed: () {
                            if (userInfosChanged.isNotEmpty) {
                              changeUserInfos(userInfosChanged);
                            }
                          },
                          loading: loadingSave,
                          title: appLocalizations.save,
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 12, top: 30),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                appLocalizations.changePW,
                                align: TextAlign.center,
                                size: 23,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),

                        AppText(
                          appLocalizations.lastPW,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 6),
                          child: FormBuilderTextField(
                            controller: _passwordController,
                            name: 'password',
                            validator: FormBuilderValidators.password(
                              minLength: 6,
                              errorText: appLocalizations.enterValidPassword,
                            ),
                            obscureText: !isVisible,
                            keyboardType: TextInputType.visiblePassword,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.none,
                            decoration: InputDecoration(
                              hintText: appLocalizations.password,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isVisible = !isVisible;
                                  });
                                },
                                icon:
                                    isVisible
                                        ? Assets.svgs.see.svg()
                                        : Assets.svgs.notSee.svg(),
                              ),
                            ),
                          ),
                        ),

                        AppText(
                          appLocalizations.newPW,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 15),
                          child: FormBuilderTextField(
                            controller: _passwordConfirmationController,
                            name: 'confPassword',
                            validator: FormBuilderValidators.password(
                              minLength: 6,
                              errorText: appLocalizations.enterValidPassword,
                            ),
                            obscureText: !isConfirmVisible,
                            keyboardType: TextInputType.visiblePassword,
                            textInputAction: TextInputAction.done,
                            textCapitalization: TextCapitalization.none,
                            decoration: InputDecoration(
                              hintText: appLocalizations.password,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isConfirmVisible = !isConfirmVisible;
                                  });
                                },
                                icon:
                                    isConfirmVisible
                                        ? Assets.svgs.see.svg()
                                        : Assets.svgs.notSee.svg(),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(bottom: 30),
                          child: AppButton(
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                if(_passwordController.text.trim() !=_passwordConfirmationController.text.trim()){
                                  Loading.toast(text: "Mots de passes différents", isSuccess: false, isAlert: true);
                                }else{
                                  passwordChangeDialog();
                                }
                              }
                            },
                            backgroundColor: Colors.white,
                            borderColor: AppColors.orange700,
                            child: AppText(
                              appLocalizations.modifi,
                              color: AppColors.orange700,
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),

                        // delete account
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                appLocalizations.deleteAccount,
                                align: TextAlign.center,
                                size: 20,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                appLocalizations.deleteAccountMsg,
                                size: 16,
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(bottom: 50),
                          child: AppButton(
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                deleteAccountDialog();
                              }
                            },
                            backgroundColor: AppColors.red500,
                            child: AppText(
                              appLocalizations.delete,
                              color: AppColors.white50,
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),

                        // disconnexion
                        Padding(
                          padding: EdgeInsets.only(bottom: 20),
                          child: AppButton(
                            onPressed: () async {
                              await GetStorage().erase();
                              if (context.mounted) {
                                context.go(AppRoute.login);
                              }
                            },
                            backgroundColor: Colors.white,
                            borderColor: AppColors.red500,
                            child: AppText(
                              appLocalizations.disconnexion,
                              color: AppColors.red500,
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    );
  }
}
