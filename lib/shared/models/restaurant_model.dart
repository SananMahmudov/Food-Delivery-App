class RestaurantResponse {
  final String status;
  final int totalResults;
  final List<Restaurant> data;

  RestaurantResponse({required this.status, required this.totalResults, required this.data});

  factory RestaurantResponse.fromJson(Map<String, dynamic> json) {
    return RestaurantResponse(
      status: json['status'],
      totalResults: json['total_results'],
      data: (json['data'] as List).map((i) => Restaurant.fromJson(i)).toList(),
    );
  }
}

class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final int reviewsCount;
  final String priceRange;
  final int averageDeliveryTimeMins;
  final double deliveryFeeAzn;
  final String imageUrl;
  final String address;
  final String district;
  final bool isFeatured;
  final bool isOpen;
  final List<MenuItem> menu;

  Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.reviewsCount,
    required this.priceRange,
    required this.averageDeliveryTimeMins,
    required this.deliveryFeeAzn,
    required this.imageUrl,
    required this.address,
    required this.district,
    required this.isFeatured,
    required this.isOpen,
    required this.menu,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      cuisine: json['cuisine'],
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviews_count'],
      priceRange: json['price_range'],
      averageDeliveryTimeMins: json['average_delivery_time_mins'],
      deliveryFeeAzn: (json['delivery_fee_azn'] as num).toDouble(),
      imageUrl: json['image_url'],
      address: json['address'],
      district: json['district'],
      isFeatured: json['is_featured'],
      isOpen: json['is_open'],
      menu: (json['menu'] as List).map((i) => MenuItem.fromJson(i)).toList(),
    );
  }
}

class MenuItem {
  final String id;
  final String name;
  final double priceAzn;
  final String category;
  final String description;

  MenuItem({
    required this.id,
    required this.name,
    required this.priceAzn,
    required this.category,
    required this.description,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'],
      name: json['name'],
      priceAzn: (json['price_azn'] as num).toDouble(),
      category: json['category'],
      description: json['description'],
    );
  }
}