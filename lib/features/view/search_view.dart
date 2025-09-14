import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yumquick/core/utils/app_image.dart';
import 'package:yumquick/features/view/widget/custom_card.dart';

import '../../core/utils/app_color.dart';
import '../../core/utils/app_svg.dart';
import 'item_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      appBar: AppBar(
        backgroundColor: AppColor.primary,
        leading: IconButton(
          icon: SvgPicture.asset(AppSvg.arrow),
          onPressed: () {},
        ),
        title: SizedBox(
          height: 26,
          width: double.infinity,
          child: TextFormField(
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ),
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
          padding: const EdgeInsets.symmetric(vertical: 43, horizontal: 36),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ItemView()),
                    );
                  },
                  child: CustomCard(
                    image: AppImage.mexicanAppetizer,
                    price: '50.00 \$',
                    title: 'Mexican Appetizer',
                    description: 'Tortilla Chips With Toppings',
                    rating: '5.0',
                  ),
                ),
                  
                SizedBox(height: 25),
                CustomCard(
                  image: AppImage.porkSkewer,
                  price: '12.99 \$',
                  title: 'Pork Skewer',
                  description:
                      'Marinated in a rich blend of herbs and spices,\n then grilled to perfection, served with a side of\n zesty dipping sauce.',
                  rating: '4.0',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
