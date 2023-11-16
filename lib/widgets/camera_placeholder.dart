import 'package:flutter/material.dart';
import 'package:ozstaff/constants/images.dart';

class CameraPlaceholder extends StatelessWidget {
  const CameraPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 5, right: 8, bottom: 40),
          child: Center(child: Image.asset(Images.edges)),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5, right: 8, bottom: 40),
          child: Center(
            child: SizedBox(
                height: 240, width: 240, child: Image.asset(Images.rounded)),
          ),
        ),
        // Center(
        //   child: SizedBox(
        //     height: 170,
        //     width: 170,
        //     child: Image.asset(Images.faceIcon),
        //   ),
        // ),
        Padding(
          padding: const EdgeInsets.only(left: 5, right: 8, top: 10),
          child: Center(child: Image.asset(Images.seperatorGreen)),
        ),
      ],
    );
  }
}
