class ServiceModel {
  String id;
  String userId;
  String name;
  String description;
  String address;
  bool appointmentAvailable;
  double rating;
  String appointmentBooked;
  String profileImage;
  String totalReview;
  PrimaryService primaryService;
  SecondaryService secondaryService;
  List<ReviewModel> reviews;


  ServiceModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.address,
    required this.appointmentAvailable,
    required this.rating,
    required this.appointmentBooked,
    required this.profileImage,
    required this.totalReview, // Add to constructor
    required this.primaryService,
    required this.secondaryService,
    this.reviews = const [],
  });

  factory ServiceModel.fromMap(Map<String, dynamic> data) {
    return ServiceModel(
      id: data['id'] ?? '',
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      address: data['address'] ?? '',
      appointmentAvailable: data['appointmentAvailable'] ?? false,
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      appointmentBooked: data['appointment_booked'] ?? '0',
      profileImage: data['profileImage'] ?? '',
      totalReview: data['total_review'] ?? '0',
      primaryService: PrimaryService.fromMap(data['primaryService'] ?? {}),
      secondaryService: SecondaryService.fromMap(data['secondaryService'] ?? {}),
        reviews: (data['reviews'] as Map<String, dynamic>?)?.values
            .map((review) => ReviewModel.fromMap(review))
            .toList() ??
            [],
    );
  }
}


class PrimaryService {
  String category;
  String price;
  String discount;
  String description;
  String image;
  List<SubService> subServices;

  PrimaryService({
    required this.category,
    required this.price,
    required this.discount,
    required this.description,
    required this.image,
    required this.subServices,
  });

  factory PrimaryService.fromMap(Map<String, dynamic> data) {
    return PrimaryService(
      category: data['category'] ?? '',
      price: data['price'] ?? '',
      discount: data['discount'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
      subServices: (data['subServices'] as List<dynamic>?)
          ?.map((subService) => SubService.fromMap(subService))
          .toList() ??
          [],
    );
  }
}

class SecondaryService {
  String category;
  String price;
  String discount;
  String description;
  String image;
  List<SubService> subServices;

  SecondaryService({
    required this.category,
    required this.price,
    required this.discount,
    required this.description,
    required this.image,
    required this.subServices,
  });

  factory SecondaryService.fromMap(Map<String, dynamic> data) {
    return SecondaryService(
      category: data['category'] ?? '',
      price: data['price'] ?? '',
      discount: data['discount'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
      subServices: (data['subServices'] as List<dynamic>?)
          ?.map((subService) => SubService.fromMap(subService))
          .toList() ??
          [],
    );
  }
}

class SubService {
  String id;
  String category;
  String price;
  String discount;
  String image;

  SubService({
    required this.id,
    required this.category,
    required this.price,
    required this.discount,
    required this.image,
  });

  factory SubService.fromMap(Map<String, dynamic> data) {
    return SubService(
      id: data['id'] ?? '',
      category: data['category'] ?? '',
      price: data['price'] ?? '',
      discount: data['discount'] ?? '',
      image: data['image'] ?? '',
    );
  }
}


class ReviewModel {
  String reviewId;
  String username;
  String description;
  double rating;
  DateTime timestamp;

  ReviewModel({
    required this.reviewId,
    required this.username,
    required this.description,
    required this.rating,
    required this.timestamp,
  });

  factory ReviewModel.fromMap(Map<String, dynamic> data) {
    return ReviewModel(
      reviewId: data['reviewId'] ?? '',
      username: data['username'] ?? '',
      description: data['description'] ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      timestamp: DateTime.parse(data['timestamp']),
    );
  }
}