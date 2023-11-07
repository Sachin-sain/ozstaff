import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';

class OZChatTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;

  const OZChatTextField({super.key, this.hintText, this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: AppTextStyle.normalTextStyle(FontSize.sp_12, Colors.black),
      cursorColor: AppColors.appColor,
      controller: controller,
      textInputAction: TextInputAction.done,
      maxLines: null,
      inputFormatters: [LengthLimitingTextInputFormatter(140)],
      decoration: InputDecoration(
        isDense: true,
        helperText: " ",
        filled: true,
        fillColor: AppColors.borderColor.withOpacity(0.6),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HeightDimensions.h_20),
            borderSide: const BorderSide(
              color: AppColors.transParent,
            )),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(HeightDimensions.h_20),
            borderSide: const BorderSide(
              color: Color(0xFFD8D8D8),
            )),
        border: const OutlineInputBorder(borderSide: BorderSide.none),
        hintText: hintText ?? '',
      ),
    );
  }
}
