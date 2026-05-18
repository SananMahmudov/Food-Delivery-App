import 'package:food_app/shared/models/restaurant_model.dart';


class RestaurantService {
  Future<List<Restaurant>> fetchRestaurants() async {
    // Симулируем задержку сети интернета (800 миллисекунд)
    await Future.delayed(const Duration(milliseconds: 800));

    // Возвращаем список с реальными рабочими URL-картинками из интернета
    return [
      Restaurant(
        id: "baku_rest_001",
        name: "Shirvanshah Museum Restaurant",
        cuisine: "Azerbaijani National",
        rating: 4.8,
        reviewsCount: 1240,
        priceRange: "",
        averageDeliveryTimeMins: 45,
        deliveryFeeAzn: 3.50,
        // Живая ссылка из интернета (Unsplash)
        imageUrl: "https://images.unsplash.com/photo-1541532713592-79a0317b6b77?q=80&w=600&auto=format&fit=crop",
        address: "86 Salatin Asgarova Str, Baku",
        district: "Nasimi",
        isFeatured: true,
        isOpen: true,
        menu: [],
      ),
      Restaurant(
        id: "baku_rest_003",
        name: "Anadolu Cafe & Restaurant",
        cuisine: "Turkish & Middle Eastern",
        rating: 4.5,
        reviewsCount: 2150,
        priceRange: "",
        averageDeliveryTimeMins: 30,
        deliveryFeeAzn: 0.00, // В верстке отобразится как "Free"
        // Еще одна живая ссылка на интерьер/еду ресторана
        imageUrl: "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=600&auto=format&fit=crop",
        address: "5 Pushkin Str, Baku",
        district: "Sabail",
        isFeatured: true,
        isOpen: true,
        menu: [],
      ),
      Restaurant(
        id: "baku_rest_004",
        name: "Paul's Baku Steakhouse",
        cuisine: "Steakhouse & European",
        rating: 4.7,
        reviewsCount: 530,
        priceRange: "",
        averageDeliveryTimeMins: 40,
        deliveryFeeAzn: 4.50,
        imageUrl: "https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=600&auto=format&fit=crop",
        address: "Nigar Rafibeyli Str, Baku",
        district: "Fountain Square",
        isFeatured: false,
        isOpen: true,
        menu: [],
      ),
    ];
  }
}