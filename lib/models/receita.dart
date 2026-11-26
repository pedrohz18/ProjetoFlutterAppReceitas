class Receita {
  final int id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;
  final String? image;
  final int? prepTimeMinutes;
  final int? cookTimeMinutes;
  final int? servings;
  final num? rating;
  final String? difficulty;
  final List<String> mealType;

  Receita({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    this.image,
    this.prepTimeMinutes,
    this.cookTimeMinutes,
    this.servings,
    this.rating,
    this.difficulty,
    required this.mealType,
  });

  // Calcula tempo total apenas se houver pelo menos um tempo válido
  int? get tempoTotalMinutos {
    if (prepTimeMinutes == null && cookTimeMinutes == null) return null;
    return (prepTimeMinutes ?? 0) + (cookTimeMinutes ?? 0);
  }

  String get tempoFormatado {
    final total = tempoTotalMinutos;
    return total != null ? '$total min' : 'Tempo não informado';
  }

  String get avaliacaoFormatada {
    if (rating == null) return 'Sem avaliação';
    return '${rating!.toStringAsFixed(1).replaceAll('.', ',')} / 5';
  }

  factory Receita.fromJson(Map<String, dynamic> json) {
    return Receita(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
      name: (json['name'] is String && (json['name'] as String).trim().isNotEmpty)
          ? json['name']
          : 'Receita sem nome',
      ingredients: json['ingredients'] is List
          ? (json['ingredients'] as List).map((e) => e.toString()).toList()
          : [],
      instructions: json['instructions'] is List
          ? (json['instructions'] as List).map((e) => e.toString()).toList()
          : [],
      image: json['image'] is String && (json['image'] as String).isNotEmpty
          ? json['image']
          : null,
      prepTimeMinutes: json['prepTimeMinutes'] is num
          ? (json['prepTimeMinutes'] as num).toInt()
          : null,
      cookTimeMinutes: json['cookTimeMinutes'] is num
          ? (json['cookTimeMinutes'] as num).toInt()
          : null,
      servings: json['servings'] is num && (json['servings'] as num) > 0
          ? (json['servings'] as num).toInt()
          : null,
      rating: json['rating'] is num ? json['rating'] as num : null,
      difficulty: json['difficulty'] is String && (json['difficulty'] as String).isNotEmpty
          ? json['difficulty']
          : null,
      mealType: json['mealType'] is List
          ? (json['mealType'] as List).map((e) => e.toString()).toList()
          : [],
    );
  }
}