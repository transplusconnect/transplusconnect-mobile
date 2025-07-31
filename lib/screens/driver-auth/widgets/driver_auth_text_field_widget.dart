import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class DriverAuthTextFieldWidget extends StatelessWidget {
  const DriverAuthTextFieldWidget({
    super.key,
    required this.onChanged,
    required this.initValue,
    required this.title,
    required this.hintText,
    required this.subTitle,
    required this.keyboardType,
    this.isBan = false
  });
  final void Function(String? value) onChanged;
  final String? initValue;
  final String title;
  final String hintText;
  final String subTitle;
  final  TextInputType keyboardType;
  final bool isBan;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 5),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: AppColors.black500,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        Text(
          subTitle,
          style: TextStyle(fontSize: 14, color: AppColors.black500),
          textAlign: TextAlign.center,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: FormBuilderTextField(
            name: 'name',
            initialValue: initValue,
            validator:isBan ? FormBuilderValidators.match(
              RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$'),
              errorText: AppLocalizations.of(context)!.invalidIBAN,
            ): FormBuilderValidators.email(errorText: 'Message'),
           // keyboardType: TextInputType.numberWithOptions(),
            keyboardType: keyboardType,
            textInputAction: TextInputAction.go,
            onChanged: (value) {
              if (value != null && value.isEmpty) {
                onChanged(null);
              } else {
                onChanged(value);
              }
            },
            decoration: InputDecoration(
              hintText: hintText,
              fillColor: AppColors.white50,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.black100, width: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
