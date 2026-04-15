import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class AllCategories extends StatefulWidget {
  const AllCategories({super.key});

  @override
  State<AllCategories> createState() => _AllCategoriesState();
}

class _AllCategoriesState extends State<AllCategories> {
  List<bool> isActiveList = List.generate(5, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              AppTexts.allCategories,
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
        SizedBox(
          height: 80,
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(width: 16),
            clipBehavior: Clip.none,
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Align(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isActiveList[index] = !isActiveList[index];
                    });
                  },
                  child: Container(
                    width: 102,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isActiveList[index]
                          ? AppColors.onSelected
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.grey,
                          ),
                          const Spacer(),
                          const Text(
                            'All',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 8),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
