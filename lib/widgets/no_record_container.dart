import 'package:flutter/material.dart';
import 'package:ozstaff/constants/dimensions.dart';

class NoRecordContainer extends StatelessWidget {
  final String message;
  final String iconName;

  const NoRecordContainer(
      {super.key, required this.message, required this.iconName});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Spacer(),
          const Spacer(),
          SizedBox(
            width: HeightDimensions.h_165,
            child: Image.asset(
              iconName,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: WidthDimensions.w_30,
              right: WidthDimensions.w_30,
            ),
            child: Text(
              message,
              textAlign: TextAlign.center,
            ),
          ),
          const Spacer(),
          const Spacer(),
        ],
      ),
    );
  }
}
