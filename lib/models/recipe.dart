import 'dart:convert';

class Recipe {
  final String id;
  final String title;
  final String description;
  final String category;
  final String emoji;
  final int prepTime;
  final int cookTime;
  final int servings;
  final List<String> ingredients;
  final List<String> steps;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.emoji,
    required this.prepTime,
    required this.cookTime,
    required this.servings,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });

  int get totalTime => prepTime + cookTime;

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? emoji,
    int? prepTime,
    int? cookTime,
    int? servings,
    List<String>? ingredients,
    List<String>? steps,
    bool? isFavorite,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      emoji: emoji ?? this.emoji,
      prepTime: prepTime ?? this.prepTime,
      cookTime: cookTime ?? this.cookTime,
      servings: servings ?? this.servings,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'emoji': emoji,
        'prepTime': prepTime,
        'cookTime': cookTime,
        'servings': servings,
        'ingredients': ingredients,
        'steps': steps,
        'isFavorite': isFavorite,
      };

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        category: json['category'],
        emoji: json['emoji'],
        prepTime: json['prepTime'],
        cookTime: json['cookTime'],
        servings: json['servings'],
        ingredients: List<String>.from(json['ingredients']),
        steps: List<String>.from(json['steps']),
        isFavorite: json['isFavorite'] ?? false,
      );

  String toJsonString() => jsonEncode(toJson());
  factory Recipe.fromJsonString(String s) => Recipe.fromJson(jsonDecode(s));
}
