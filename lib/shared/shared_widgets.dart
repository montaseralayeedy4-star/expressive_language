import 'package:flutter/material.dart';

Widget loadingWidget() {
  return const Center(child: CircularProgressIndicator());
}

Widget sb({double w = 0, double h = 0}) {
  return SizedBox(
    width: w,
    height: h,
  );
}

Widget myDivider(
    {double h = 5, double t = 2, Color color = Colors.indigoAccent}) {
  return Divider(height: h, color: color, thickness: t);
}

Widget iconImage({required String imgUrl, double w = 60, double h = 60}) {
  return Image.asset(
    "assets/images/$imgUrl.png",
    width: w,
    height: h,
  );
}
