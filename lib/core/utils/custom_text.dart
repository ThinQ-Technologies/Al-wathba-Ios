import 'package:flutter/material.dart';

Widget buildsText(
    {required String title,
    double? size,
    FontWeight? fontWeight,
    Color? color,
    bool align = false}) {
  return align
      ? Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            // overflow: TextOverflow.fade,
            style: TextStyle(
                fontSize: size ?? 14,
                fontWeight: fontWeight ?? FontWeight.w400,
                // fontFamily: 'Nunito',
                color: color ?? Colors.black),
          ),
        )
      : Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: size ?? 14,
              fontWeight: fontWeight ?? FontWeight.w400,
              // fontFamily: 'Nunito',
              color: color ?? Colors.black),
        );
}
