import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class DriverAuthTextFieldWidget extends StatelessWidget {
  const DriverAuthTextFieldWidget({
    super.key,
    this.onPressed,
    required this.title,
    required this.subTitle,
  });
  final void Function()? onPressed;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 25, bottom: 5),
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
            name: 'nbSIRET',
            validator: FormBuilderValidators.email(errorText: 'Message'),
            keyboardType: TextInputType.numberWithOptions(),
            textInputAction: TextInputAction.go,
            decoration: InputDecoration(
              hintText: appLocalizations.enterNbSIRET,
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
