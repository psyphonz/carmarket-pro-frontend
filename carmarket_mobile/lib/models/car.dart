class Car {
  final String id;
  final String brand;
  final String model;
  final int year;
  final double price;
  final double? rentalPricePerDay;
  final int mileage;
  final String fuelType;
  final String transmission;
  final String color;
  final String description;
  final List<String> images;
  final String status; // available, rented, sold
  final Map<String, dynamic>? features;
  final DateTime createdAt;
  final DateTime updatedAt;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    this.rentalPricePerDay,
    required this.mileage,
    required this.fuelType,
    required this.transmission,
    required this.color,
    required this.description,
    required this.images,
    required this.status,
    this.features,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'] ?? json['_id'] ?? '',
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      year: json['year'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      rentalPricePerDay: json['rentalPricePerDay']?.toDouble(),
      mileage: json['mileage'] ?? 0,
      fuelType: json['fuelType'] ?? '',
      transmission: json['transmission'] ?? '',
      color: json['color'] ?? '',
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      status: json['status'] ?? 'available',
      features: json['features'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'price': price,
      'rentalPricePerDay': rentalPricePerDay,
      'mileage': mileage,
      'fuelType': fuelType,
      'transmission': transmission,
      'color': color,
      'description': description,
      'images': images,
      'status': status,
      'features': features,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  String get displayName => '$brand $model ($year)';
  
  bool get isAvailable => status == 'available';
  bool get isRented => status == 'rented';
  bool get isSold => status == 'sold';
}