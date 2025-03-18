import 'dart:io';


import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';


import 'app_color.dart';

logd(dynamic text) {
  if (kDebugMode) {
    print(text);
  }
}

Size getSize(BuildContext context) {
  return MediaQuery.of(context).size;
}

void showLoadingDialog(BuildContext context) {
  showDialog(
      context: context,
      builder: (context) {
        return const Dialog(
          child: SizedBox(
            width: 40,
            height: 60,
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: CircularProgressIndicator(),
              ),
            ),
          ),
        );
      });
}



String masqueEmail(String email) {
  List<String> strings = email.split("@");
  String first = "${strings[0].substring(0, 3)}********";

  String emailMasque = "$first@${strings[1]}";

  return emailMasque;
}


String getValidGender(String gender) {
  if (gender == 'Homme') {
    return "male";
  } else if (gender == "Femme") {
    return "female";
  } else {
    return "Autre";
  }
}



