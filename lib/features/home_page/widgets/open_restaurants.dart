import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/shared/constants/app_assets.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class OpenRestaurants extends StatelessWidget {
  const OpenRestaurants({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppTexts.openRestaurants,
              style: TextStyle(color: AppColors.primaryGrey, fontSize: 20),
            ),
            Spacer(),
            TextButton(
              onPressed: () {},
              child: Text(
                AppTexts.seeAll,
                style: TextStyle(color: AppColors.primaryGrey, fontSize: 20),
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.hintColor),
          ],
        ),
        SizedBox(height: 20),
        ListView.builder(
          itemCount: 7,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 160,
                  child: SvgPicture.asset(
                    AppAssets.restaurantImage,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  AppTexts.restaurantName,
                  style: TextStyle(
                    color: AppColors.darkBlue,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  AppTexts.restaurantLittleMenu,
                  style: TextStyle(color: AppColors.hintColor),
                ),
                SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(right: 96),
                  child: Row(
                    children: [
                      Icon(
                        Icons.star_outline,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      Text(
                        AppTexts.startPoint,
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.star_outline,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      Text(
                        AppTexts.free,
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.timer_outlined,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      Text(
                        AppTexts.deliveryTime,
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            );
          },
        ),
      ],
    );
  }
}
