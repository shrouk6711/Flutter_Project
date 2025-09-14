import 'package:flutter/material.dart';

import 'app_color.dart';

class AppTextStyle {
  static TextStyle fs18CwFw400 = TextStyle(
    fontSize: 18,
    color: Colors.white,
    fontWeight: FontWeight.w400,
  );

  static TextStyle fs16CbFw400 = TextStyle(
    fontSize: 16,
    color: AppColor.brown,
    fontWeight: FontWeight.w400,
  );

  static TextStyle fs18CbFw600 = TextStyle(
    fontSize: 18,
    color: AppColor.brown,
    fontWeight: FontWeight.w600,
  );

  static TextStyle fs20Fw500 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static TextStyle fs12Fw300 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w300,
  );

  static TextStyle fs24CoFw700 = TextStyle(
    color: AppColor.orange,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
}
