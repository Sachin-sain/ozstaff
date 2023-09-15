import 'package:flutter/material.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/fontsize.dart';

import '../constants/appcolors.dart';

class OzTextField extends StatelessWidget {
  final String? label;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final Color? color;
  const OzTextField({super.key, this.label,this.prefixIcon,this.controller,this.color});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: AppTextStyle.normalTextStyle(FontSize.sp_15, Colors.black),
      cursorColor: AppColors.appColor,
      controller: controller,
      decoration:  InputDecoration(
        prefixIcon: prefixIcon ?? const SizedBox(),
          filled: true,
          fillColor: color ?? AppColors.scaffold,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(
                color: Color(0xFFD8D8D8),
              )),
          focusedBorder:  OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(
                color: Color(0xFFD8D8D8),
              )),
          border: const OutlineInputBorder(
              borderSide: BorderSide.none
          ),
          labelText: label ?? 'label',
          floatingLabelStyle:  AppTextStyle.normalTextStyle(FontSize.sp_18, Colors.black),
          labelStyle:  AppTextStyle.normalTextStyle(FontSize.sp_14, Colors.black)),
    );
  }
}
