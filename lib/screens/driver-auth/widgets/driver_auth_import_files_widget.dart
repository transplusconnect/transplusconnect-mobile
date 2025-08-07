import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class DriverAuthImportFilesWidget extends StatefulWidget {
  const DriverAuthImportFilesWidget({
    super.key,
    required this.onChargedUrl,
    required this.title,
    required this.subTitle,
    this.isImages = false,
    this.url,
  });
  final void Function(String url) onChargedUrl;
  final String title;
  final String subTitle;
  final bool isImages;
  final String? url;

  @override
  State<DriverAuthImportFilesWidget> createState() =>
      _DriverAuthImportFilesWidgetState();
}

class _DriverAuthImportFilesWidgetState
    extends State<DriverAuthImportFilesWidget> {
  double progress = 0.0;
  String? downloadUrl;
  String? fileName;

  @override
  void initState() {
    super.initState();
    if (widget.url != null) {
      progress = 1;
    }
  }

  String? extractFileNameFromFirebaseUrl(String? url) {
    if (url == null) {
      return null;
    }
    final uri = Uri.parse(url);
    final path = uri.pathSegments.last;
    final decodedPath = Uri.decodeComponent(path);
    return decodedPath.split('/').last;
  }

  Future<void> uploadFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg','jpeg','png','pdf']
    );
    if (result == null || result.files.single.path == null) return;

    setState(() {
      progress = 0.01;
      downloadUrl = null;
      fileName = null;
    });
    File file = File(result.files.single.path!);
    fileName = result.files.single.name;
    final storageRef = FirebaseStorage.instance.ref().child(
      'driver_auth/$fileName',
    );

    final uploadTask = storageRef.putFile(file);

    uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
      setState(() {
        progress = snapshot.bytesTransferred / snapshot.totalBytes + 0.01;
      });
    });

    final snapshot = await uploadTask;
    final url = await snapshot.ref.getDownloadURL();
    widget.onChargedUrl(url);
    setState(() {
      progress = 1;
      downloadUrl = url;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 25, bottom: 5),
          child: Text(
            widget.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: AppColors.black500,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        Text(
          widget.subTitle,
          style: TextStyle(fontSize: 14, color: AppColors.black500),
          textAlign: TextAlign.center,
        ),

        Container(
          width: 100.w,
          margin: EdgeInsets.symmetric(vertical: 15),
          padding: EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: AppColors.white50,
            border: DashedBorder.fromBorderSide(
              side: BorderSide(color: AppColors.orange700, width: 2),
              dashLength: 5,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              if (progress == 1)
                Icon(Icons.check_circle, size: 100, color: AppColors.orange700),
              if (progress != 1)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    if (progress > 0 && progress < 1)
                      SizedBox(
                        height: 115,
                        width: 115,
                        child: CircularProgressIndicator(
                          backgroundColor: AppColors.grey200,
                          color: AppColors.orange700,
                          value: progress,
                        ),
                      ),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: AppColors.orange50,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: Assets.images.files.provider(),
                        ),
                      ),
                    ),
                  ],
                ),

              Padding(
                padding: const EdgeInsets.only(
                  bottom: 15,
                  top: 20,
                  left: 20,
                  right: 20,
                ),
                child: Text(
                  fileName ??
                      extractFileNameFromFirebaseUrl(widget.url) ??
                      (widget.isImages
                          ? appLocalizations.importImagesHere
                          : appLocalizations.importFilesHere),
                  style: TextStyle(fontSize: 14, color: AppColors.black400),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(
                height: 29,
                child: ElevatedButton(
                  onPressed:
                      !(progress > 0 && progress < 1) ? uploadFile : null,
                  style: ElevatedButton.styleFrom(
                    elevation: 1,
                    backgroundColor: AppColors.orange700,
                    shape: RoundedRectangleBorder(
                      side: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: AppText(
                    appLocalizations.getFiles,
                    color: AppColors.white50,
                    size: 11,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
