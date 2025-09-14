import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yumquick/core/utils/app_svg.dart';
import 'package:yumquick/core/utils/app_text_style.dart';
import 'package:yumquick/features/view/widget/custom_container.dart';

import '../../../core/utils/app_color.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.primary,
      leading: IconButton(
        icon: SvgPicture.asset(AppSvg.arrow),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Mexican Appetizer', style: AppTextStyle.fs20Fw500),
              SizedBox(width: 10),
              CustomContainer(height: 5, width: 5, borderRadius: 24, color: AppColor.orange),
              Spacer(),
              CustomContainer(
                height: 21,
                width: 21,
                borderRadius: 50,
                color: AppColor.orange,
                child: Center(child: SvgPicture.asset(AppSvg.fav)),
              ),
            ],
          ),
          CustomContainer(
            height: 20,
            width: 45,
            borderRadius: 30,
            color: AppColor.orange,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('5.0', style: AppTextStyle.fs18CwFw400),
                SizedBox(width: 5),
                SvgPicture.asset(AppSvg.star),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
