import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../services/app_colour.dart';

class CommonCardComponent extends StatelessWidget {
  const CommonCardComponent({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4.r,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.r),
        side: const BorderSide(
          color: AppColour.hkmUdaipur,
        ),
      ),
      child: Padding(
        padding:padding??EdgeInsets.zero,
        child: child,
      ),
    );
  }
}
