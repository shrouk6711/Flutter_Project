import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/utils/app_color.dart';
import '../../../core/utils/app_svg.dart';
import '../../../core/utils/app_text_style.dart';
import 'custom_container.dart';

class CustomRow extends StatelessWidget {
  final String text;

  const CustomRow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: AppTextStyle.fs24CoFw700),
        Spacer(),
        CustomContainer(
          height: 21,
          width: 21,
          borderRadius: 50,
          color: AppColor.orangeLight,
          child: Center(child: SvgPicture.asset(AppSvg.minced)),
        ),
        SizedBox(width: 40),
        CustomContainer(
          height: 21,
          width: 21,
          borderRadius: 50,
          color: AppColor.orange,
          child: Center(child: SvgPicture.asset(AppSvg.add)),
        ),
      ],
    );
  }
}
