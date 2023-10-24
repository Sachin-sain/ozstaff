import 'package:flutter/material.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import '../constants/appcolors.dart';

class OzTextField extends StatelessWidget {
  final String? label;
  final Widget? prefixIcon;
  final Widget? sufixIcon;
  final TextEditingController? controller;
  final Color? color;
  final double? height;
  final double? borderRadius;
  final Color? borderColor;
  final int? maxlines;
  final bool heightEnable;
  final bool boldStyle;
  final String? hintText;
  final bool? isObscureText;
  final FloatingLabelBehavior floatingLabelBehavior;
  final TextStyle? style;
  final String? Function(String?)? validator;

  const OzTextField({
    super.key,
    this.height,
    this.maxlines,
    this.label,
    this.prefixIcon,
    this.controller,
    this.color,
    this.borderColor,
    this.heightEnable = true,
    this.boldStyle = false,
    this.borderRadius,
    this.hintText,
    this.style,
    this.sufixIcon,
    this.isObscureText,
    this.floatingLabelBehavior = FloatingLabelBehavior.auto,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return heightEnable
        ? SizedBox(
            height: HeightDimensions.h_50,
            child: TextFormField(
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              obscureText: isObscureText ?? false,
              enableSuggestions: !(isObscureText ?? false),
              autocorrect: !(isObscureText ?? false),
              maxLines: maxlines ?? 1,
              obscuringCharacter: "*",
              style: style ??
                  AppTextStyle.normalTextStyle(FontSize.sp_15, Colors.black),
              cursorColor: AppColors.appColor,
              controller: controller,
              decoration: InputDecoration(
                  floatingLabelBehavior: floatingLabelBehavior,
                  prefixIcon: prefixIcon,
                  suffixIcon: sufixIcon,
                  filled: true,
                  fillColor: color ?? AppColors.scaffold,
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                          borderRadius ?? HeightDimensions.h_20),
                      borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFD8D8D8),
                      )),
                  errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                          borderRadius ?? HeightDimensions.h_20),
                      borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFD8D8D8),
                      )),
                  focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                          borderRadius ?? HeightDimensions.h_20),
                      borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFD8D8D8),
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                          borderRadius ?? HeightDimensions.h_20),
                      borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFD8D8D8),
                      )),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  labelText: label ?? '',
                  hintText: hintText ?? '',
                  floatingLabelStyle: boldStyle
                      ? AppTextStyle.themeBoldNormalTextStyle(
                          fontSize: FontSize.sp_18, color: Colors.black)
                      : AppTextStyle.normalTextStyle(
                          FontSize.sp_18, Colors.black),
                  labelStyle: AppTextStyle.normalTextStyle(
                      FontSize.sp_14, Colors.black)),
            ),
          )
        : TextFormField(
            maxLines: maxlines ?? 1,
            style: style ??
                AppTextStyle.normalTextStyle(FontSize.sp_15, Colors.black),
            cursorColor: AppColors.appColor,
            validator: validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            controller: controller,
            obscuringCharacter: "*",
            obscureText: isObscureText ?? false,
            enableSuggestions: !(isObscureText ?? false),
            autocorrect: !(isObscureText ?? false),
            decoration: InputDecoration(
                prefixIcon: prefixIcon,
                suffixIcon: sufixIcon,
                floatingLabelBehavior: floatingLabelBehavior,
                filled: true,
                fillColor: color ?? AppColors.scaffold,
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                labelText: label ?? 'label',
                alignLabelWithHint: true,
                hintText: hintText ?? '',
                floatingLabelStyle: boldStyle
                    ? AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_18, color: Colors.black)
                    : AppTextStyle.normalTextStyle(
                        FontSize.sp_18, Colors.black),
                labelStyle:
                    AppTextStyle.normalTextStyle(FontSize.sp_14, Colors.black)),
          );
  }
}

class OzTextLabelField extends StatelessWidget {
  final String? label;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final Color? color;
  final double? height;
  final double? borderRadius;
  final Color? borderColor;
  final int? maxlines;
  final bool heightEnable;
  final String? hintText;
  final String? Function(String?)? validator;

  const OzTextLabelField(
      {super.key,
      this.height,
      this.maxlines,
      this.label,
      this.validator,
      this.prefixIcon,
      this.controller,
      this.color,
      this.borderColor,
      this.heightEnable = true,
      this.borderRadius,
      this.hintText});

  @override
  Widget build(BuildContext context) {
    return heightEnable
        ? SizedBox(
            height: HeightDimensions.h_50,
            child: TextFormField(
              maxLines: maxlines ?? 1,
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              style: AppTextStyle.normalTextStyle(FontSize.sp_15, Colors.black),
              cursorColor: AppColors.appColor,
              controller: controller,
              decoration: InputDecoration(
                prefixIcon: prefixIcon,
                filled: true,
                fillColor: color ?? AppColors.scaffold,
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                hintText: hintText ?? '',
              ),
            ),
          )
        : TextFormField(
            maxLines: maxlines ?? 1,
            validator: validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: AppTextStyle.normalTextStyle(FontSize.sp_15, Colors.black),
            cursorColor: AppColors.appColor,
            controller: controller,
            decoration: InputDecoration(
                prefixIcon: prefixIcon,
                filled: true,
                fillColor: color ?? AppColors.scaffold,
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        borderRadius ?? HeightDimensions.h_20),
                    borderSide: BorderSide(
                      color: borderColor ?? const Color(0xFFD8D8D8),
                    )),
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                labelText: label ?? 'label',
                alignLabelWithHint: true,
                floatingLabelStyle:
                    AppTextStyle.normalTextStyle(FontSize.sp_18, Colors.black),
                labelStyle:
                    AppTextStyle.normalTextStyle(FontSize.sp_14, Colors.black)),
          );
  }
}
