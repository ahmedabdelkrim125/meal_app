class MealModel {
  final String name;
  final int calories;
  final String image;
  final String description;
  final String mealType;

  MealModel({
    required this.name,
    required this.calories,
    required this.image,
    required this.description,
    required this.mealType,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'calories': calories,
      'image': image,
      'description': description,
      'mealType': mealType,
    };
  }

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      name: json['name'] as String? ?? '',
      calories: json['calories'] as int? ?? 0,
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ?? '',
      mealType: json['mealType'] as String? ?? '',
    );
  }
}