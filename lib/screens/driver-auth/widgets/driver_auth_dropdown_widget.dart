import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:transplusconnect/core/utils/app_color.dart';

class DriverAuthDropdownWidget extends StatelessWidget {
  const DriverAuthDropdownWidget({
    super.key,
    required this.onChanged,
    required this.initValue,
    required this.title,
    required this.hintText,
    required this.subTitle,
    required this.items,
  });

  final void Function(String? value) onChanged;
  final String? initValue;
  final String title;
  final String hintText;
  final String subTitle;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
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
          child: FormBuilderDropdown<String>(
            name: 'dropdown_field',
            initialValue: initValue,
            hint: Text(hintText),
            decoration: InputDecoration(
              hintText: hintText,
              fillColor: AppColors.white50,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.black100, width: 1),
              ),
            ),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(errorText: 'Ce champ est obligatoire'),
            ]),
            items: items
                .map((item) => DropdownMenuItem(
              value: item,
              child: Text(item),
            ))
                .toList(),
            onChanged: (value) {
              onChanged(value);
            },
          ),
        ),
      ],
    );
  }
}
