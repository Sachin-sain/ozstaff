import 'package:flutter/cupertino.dart';
import 'package:ozstaff/constants/appcolors.dart';

class OZActivityIndicator extends StatelessWidget {
  final double? raidus;
  final Color? color;
  const OZActivityIndicator({super.key, this.raidus, this.color});

  @override
  Widget build(BuildContext context) {
    return CupertinoActivityIndicator(
      color: color ?? AppColors.black,
      radius: raidus ?? 20.0,
    );
  }
}
