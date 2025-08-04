import 'package:flutter/cupertino.dart';

class ReusableContainer extends StatelessWidget {
  final Color color;
  final Widget? child;
  final double? height;
  final double? width;

  const ReusableContainer({
    super.key,
    required this.color,
    this.child,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(child: child),
    );
  }
}
