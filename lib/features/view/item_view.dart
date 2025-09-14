import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yumquick/core/utils/app_image.dart';
import 'package:yumquick/core/utils/app_text_style.dart';
import 'package:yumquick/features/view/widget/customRow.dart';
import 'package:yumquick/features/view/widget/custom_app_bar.dart';

import '../../core/utils/app_color.dart';
import '../../core/utils/app_svg.dart';

class ItemView extends StatelessWidget {
  static const String routeName = 'ItemView';
  const ItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36, vertical: 29),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(36),
                child: Image.asset(AppImage.mexicanAppetizer),
              ),
              SizedBox(height: 34),
              CustomRow(
                text: '50.00 \$',
              ),
              SizedBox(height: 16),
              Divider(color: AppColor.orangeLight, thickness: 2),
              SizedBox(height: 18),
              Text(
                'Tortilla Chips With Toppings',
                style: AppTextStyle.fs16CbFw400,
              ),
              SizedBox(height: 57),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.orange,
                    foregroundColor: Colors.white,
                    textStyle: AppTextStyle.fs20Fw500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppSvg.cart),
                      SizedBox(width: 10),
                      Text('Add to Cart'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
