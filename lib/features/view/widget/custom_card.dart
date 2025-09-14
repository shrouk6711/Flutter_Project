import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/utils/app_color.dart';
import '../../../core/utils/app_svg.dart';
import '../../../core/utils/app_text_style.dart';
import 'custom_container.dart';

class CustomCard extends StatelessWidget {
  final String image;
  final String price;
  final String title;
  final String description;
  final String rating;

  const CustomCard({
    super.key,
    required this.image,
    required this.price,
    required this.title,
    required this.description,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(36),
          child: Image.asset(image),
        ),
        SizedBox(height: 34),
        Row(
          children: [
            Text(title, style: AppTextStyle.fs20Fw500),
            SizedBox(width: 11),
            CustomContainer(
              height: 5,
              width: 5,
              borderRadius: 24,
              color: AppColor.orange,
            ),
            SizedBox(width: 11),
            CustomContainer(
              height: 20,
              width: 45,
              borderRadius: 30,
              color: AppColor.orange,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(rating, style: AppTextStyle.fs18CwFw400),
                  SizedBox(width: 5),
                  SvgPicture.asset(AppSvg.star),
                ],
              ),
            ),
            Spacer(),
            Text(price, style: AppTextStyle.fs24CoFw700),
          ],
        ),
        Text(description),
        SizedBox(height: 16),
        Divider(color: AppColor.orangeLight, thickness: 2),
      ],
    );
  }
}
