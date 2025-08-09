import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'app_color.dart';


class Loading {


  static void show([String? text]) {
    EasyLoading.instance.userInteractions = false;
    EasyLoading.show(status: text ?? 'Loading...');
  }

  static void toast({required String text, bool isSuccess = false, bool isAlert = false}) {
    if(isSuccess){
      EasyLoading.instance.backgroundColor = AppColors.green300;
      EasyLoading.instance.toastPosition = EasyLoadingToastPosition.bottom;
    }
    if(isAlert){
      EasyLoading.instance.backgroundColor = AppColors.red300;
      EasyLoading.instance.toastPosition = EasyLoadingToastPosition.bottom;

    }
    EasyLoading.showToast(text);
  }

  static void dismiss() {
    EasyLoading.instance.userInteractions = true;
    EasyLoading.dismiss();
  }
}