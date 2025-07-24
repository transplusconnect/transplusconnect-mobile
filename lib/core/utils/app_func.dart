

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

Future<String> uploadFileToFirebaseStorage(File file, [String directoryPath= "orders_images"]) async{
  String fileName = DateTime.now().millisecondsSinceEpoch.toString() +
      file.path.split('/').last;
  final storageRef = FirebaseStorage.instance.ref().child(
    '$directoryPath/$fileName',
  );

  final uploadTask = storageRef.putFile(file);

  final snapshot = await uploadTask;
  final url = await snapshot.ref.getDownloadURL();
  return url;
}

String convertTime(int totalSecondes) {
  final jours = totalSecondes ~/ 86400;
  final heures = (totalSecondes % 86400) ~/ 3600;
  final minutes = (totalSecondes % 3600) ~/ 60;
  final secondes = totalSecondes % 60;

  List<String> parties = [];

  if (jours > 0) {
    parties.add('$jours ${jours > 1 ? "jrs" : "jr"}');
  }
  if (heures > 0) {
    parties.add('$heures ${heures > 1 ? "h" : "h"}');
  }
  if (minutes > 0) {
    parties.add('$minutes ${minutes > 1 ? "m" : "m"}');
  }
  if (secondes > 0) {
    parties.add('$secondes ${secondes > 1 ? "s" : "s"}');
  }

  return parties.isNotEmpty ? parties.join(' ') : '0 seconde';
}


int convertToSecondes(String dureeAnglaise) {
  final joursExp = RegExp(r'(\d+)\s*day');
  final heuresExp = RegExp(r'(\d+)\s*hour');
  final minutesExp = RegExp(r'(\d+)\s*min');
  final secondesExp = RegExp(r'(\d+)\s*sec');

  int total = 0;

  final joursMatch = joursExp.firstMatch(dureeAnglaise);
  if (joursMatch != null) {
    total += int.parse(joursMatch.group(1)!) * 86400;
  }

  final heuresMatch = heuresExp.firstMatch(dureeAnglaise);
  if (heuresMatch != null) {
    total += int.parse(heuresMatch.group(1)!) * 3600;
  }

  final minutesMatch = minutesExp.firstMatch(dureeAnglaise);
  if (minutesMatch != null) {
    total += int.parse(minutesMatch.group(1)!) * 60;
  }

  final secondesMatch = secondesExp.firstMatch(dureeAnglaise);
  if (secondesMatch != null) {
    total += int.parse(secondesMatch.group(1)!);
  }

  return total;
}
