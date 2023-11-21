import 'package:flutter/cupertino.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/images.dart';

class OZActivityIndicator extends StatelessWidget {
  final double? raidus;
  final Color? color;
  const OZActivityIndicator({super.key, this.raidus, this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: HeightDimensions.h_150,
        width: HeightDimensions.h_150,
        child: const Image(image: AssetImage(Images.loaderOne)));

    // CupertinoActivityIndicator(
    //   color: color ?? AppColors.black,
    //   radius: raidus ?? 20.0,
    // );
  }
}
