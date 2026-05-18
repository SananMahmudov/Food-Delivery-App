import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';
import 'package:food_app/shared/models/restaurant_model.dart'; // Путь к твоей модели

class OpenRestaurants extends StatelessWidget {
  // 1. Принимаем список ресторанов, пришедший из Дио/Кубита
  final List<Restaurant> restaurants;

  const OpenRestaurants({
    super.key,
    required this.restaurants,
  });

  @override
  Widget build(BuildContext context) {
    // Если список пустой, ничего не рисуем
    if (restaurants.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppTexts.openRestaurants,
              style: TextStyle(color: AppColors.primaryGrey, fontSize: 20),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: Text(
                AppTexts.seeAll,
                style: TextStyle(color: AppColors.primaryGrey, fontSize: 20),
              ),
            ),
            const SizedBox(width: 10),
            Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.hintColor),
          ],
        ),
        const SizedBox(height: 20),
        ListView.builder(
          // 2. Длина списка теперь динамическая
          itemCount: restaurants.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            // Получаем конкретный ресторан по индексу
            final restaurant = restaurants[index];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 160,
                  // 3. Заменяем SvgPicture на Image.network для загрузки реального фото по ссылке
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12), // Скругление, чтобы фотки выглядели аккуратно
                    child: Image.network(
                      restaurant.imageUrl,
                      fit: BoxFit.cover, // cover масштабирует фотку без искажений пропорций
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.restaurant, size: 40, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // 4. Название ресторана из API
                Text(
                  restaurant.name,
                  style: TextStyle(
                    color: AppColors.darkBlue,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),
                // 5. Описание кухни (например: "Traditional Azerbaijani • Old City")
                Text(
                  '${restaurant.cuisine} • ${restaurant.district}',
                  style: TextStyle(color: AppColors.hintColor),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(right: 96), // Твой оригинальный отступ сохранен
                  child: Row(
                    children: [
                      Icon(
                        Icons.star_outline,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 4),
                      // 6. Реальный рейтинг (например: 4.8)
                      Text(
                        restaurant.rating.toString(),
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.delivery_dining_outlined, // Иконка доставки вместо второй звезды
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 4),
                      // 7. Стоимость доставки. Если 0 — пишем "Free", если нет — цену в AZN
                      Text(
                        restaurant.deliveryFeeAzn == 0 
                            ? AppTexts.free 
                            : '${restaurant.deliveryFeeAzn.toStringAsFixed(2)} AZN',
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.timer_outlined,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 4),
                      // 8. Время доставки из API (например: "45 min")
                      Text(
                        '${restaurant.averageDeliveryTimeMins} min',
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ],
    );
  }
}