

import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';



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


shutKeyBoard(BuildContext context) {
  FocusScope.of(context).unfocus();
}

Future<String> uploadFileToFirebaseStorage(File file) async{
  String fileName = DateTime.now().millisecondsSinceEpoch.toString() +
      file.path.split('/').last;
  final storageRef = FirebaseStorage.instance.ref().child(
    'orders_images/$fileName',
  );

  final uploadTask = storageRef.putFile(file);

  final snapshot = await uploadTask;
  final url = await snapshot.ref.getDownloadURL();
  return url;
}



