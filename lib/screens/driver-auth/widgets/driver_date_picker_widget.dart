import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:transplusconnect/core/utils/app_color.dart';

class DriverDatePickerWidget extends StatelessWidget {
  const DriverDatePickerWidget({
    super.key,
    required this.onChanged,
    required this.title,
    required this.subTitle,
    this.initialDate,
  });

  final void Function(DateTime? value) onChanged;
  final String title;
  final String subTitle;
  final DateTime? initialDate;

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
          child: FormBuilderDateTimePicker(
            name: 'birthday',
            initialValue: initialDate,
            inputType: InputType.date,
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            format: DateFormat('yyyy-MM-dd'),
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: 'AAAA-MM-JJ',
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
