import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/images.dart';

class OzStaffSwitch extends StatefulWidget {
  @required
  final bool value;
  final double width;

  @required
  final Function(bool) onChanged;
  final String textOff;
  final Color textOffColor;
  final String textOn;
  final Color textOnColor;
  final Color colorOn;
  final Color colorOff;
  final double textSize;
  final Duration animationDuration;

  const OzStaffSwitch({
    super.key,
    this.value = false,
    this.width = 80,
    this.textOff = "",
    this.textOn = "",
    this.textSize = 14.0,
    this.colorOn = AppColors.appColor,
    this.colorOff = const Color(0xFF9E9E9E),
    this.animationDuration = const Duration(milliseconds: 600),
    this.textOffColor = Colors.white,
    this.textOnColor = Colors.black,
    required this.onChanged,
  });

  @override
  RollingSwitchState createState() => RollingSwitchState();
}

class RollingSwitchState extends State<OzStaffSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  late bool turnState;

  double value = 0.0;

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
        vsync: this,
        lowerBound: 0.0,
        upperBound: 1.0,
        duration: widget.animationDuration);
    animation =
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut);
    animationController.addListener(() {
      if (value != animation.value) {
        setState(() {
          value = animation.value;
        });
      }
    });
    turnState = widget.value;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        if (turnState) {
          animationController.forward();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    Color? transitionColor = Color.lerp(widget.colorOff, widget.colorOn, value);

    return GestureDetector(
      onDoubleTap: () {
        _action();
      },
      onTap: () {
        _action();
      },
      onPanEnd: (details) {
        _action();
      },
      child: Container(
        padding: const EdgeInsets.all(3),
        width: WidthDimensions.w_62,
        decoration: BoxDecoration(
            color: transitionColor, borderRadius: BorderRadius.circular(50)),
        child: Stack(
          children: <Widget>[
            Positioned(
                top: HeightDimensions.h_6,
                left: WidthDimensions.w_6,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  height: HeightDimensions.h_1,
                  width: HeightDimensions.h_1,
                )),
            Positioned(
                top: HeightDimensions.h_10,
                left: WidthDimensions.w_12,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  height: HeightDimensions.h_3,
                  width: HeightDimensions.h_3,
                )),
            Positioned(
                top: HeightDimensions.h_3,
                left: WidthDimensions.w_15,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  height: HeightDimensions.h_1,
                  width: HeightDimensions.h_1,
                )),
            Positioned(
                left: WidthDimensions.w_8,
                top: HeightDimensions.h_18,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  height: HeightDimensions.h_1,
                  width: HeightDimensions.h_1,
                )),
            Positioned(
                left: WidthDimensions.w_18,
                top: HeightDimensions.h_18,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  height: HeightDimensions.h_1,
                  width: HeightDimensions.h_1,
                )),
            Transform.translate(
              offset: isRTL(context)
                  ? Offset(-5 * value, 0)
                  : Offset(30 * value, 0), //original
              child: Opacity(
                opacity: (1 - value).clamp(0.0, 1.0),
                child: Container(
                  padding: isRTL(context)
                      ? const EdgeInsets.only(left: 10)
                      : const EdgeInsets.only(right: 10),
                  alignment: isRTL(context)
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  height: HeightDimensions.h_30,
                  child: Text(
                    widget.textOff,
                    style: TextStyle(
                        color: widget.textOffColor,
                        fontWeight: FontWeight.bold,
                        fontSize: widget.textSize),
                  ),
                ),
              ),
            ),
            Transform.translate(
              offset: isRTL(context)
                  ? Offset(-5 * (1 - value), 0)
                  : Offset(5 * (1 - value), 0), //original
              child: Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Container(
                  padding: isRTL(context)
                      ? const EdgeInsets.only(right: 5)
                      : const EdgeInsets.only(left: 5),
                  alignment: isRTL(context)
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  height: HeightDimensions.h_30,
                  child: Text(
                    widget.textOn,
                    style: TextStyle(
                        color: widget.textOnColor,
                        fontWeight: FontWeight.bold,
                        fontSize: widget.textSize),
                  ),
                ),
              ),
            ),
            Transform.translate(
              offset: isRTL(context)
                  ? Offset((-widget.width + 50) * value, 0)
                  : Offset((widget.width - 50) * value, 0),
              child: Transform.rotate(
                angle: 0,
                child: Container(
                  padding: EdgeInsets.all(HeightDimensions.h_5),
                  height: HeightDimensions.h_30,
                  width: HeightDimensions.h_30,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white),
                  child: Stack(
                    children: <Widget>[
                      Center(
                        child: Opacity(
                            opacity: (1 - value).clamp(0.0, 1.0),
                            child: Image.asset(
                              Images.profile,
                              color: transitionColor,
                            )),
                      ),
                      Center(
                        child: Opacity(
                          opacity: value.clamp(0.0, 1.0),
                          child: Image.asset(
                            Images.profile,
                            color: transitionColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  _action() {
    _determine(changeState: true);
  }

  _determine({bool changeState = false}) {
    // setState(() {
    //   if (changeState) turnState = !turnState;
    //   (turnState)
    //       ? animationController.forward()
    //       : animationController.reverse();

    widget.onChanged(!widget.value);
    // });
  }
}

bool isRTL(BuildContext context) {
  return Bidi.isRtlLanguage(Localizations.localeOf(context).languageCode);
}
