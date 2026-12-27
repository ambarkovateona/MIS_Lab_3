class MealCategory {
  String id;
  String name;
  String img;
  String description;

  MealCategory({
    required this.id,
    required this.name,
    required this.img,
    required this.description,
  });

  // The API descriptions contain line breaks and marks like [1], so we remove them
  MealCategory.fromJson(Map<String, dynamic> data)
    : id = data['idCategory'],
      name = data['strCategory'],
      img = data['strCategoryThumb'],
      description = data['strCategoryDescription']
          .replaceAll(RegExp(r'\[[^\]]*\]'), '')
          .replaceAll(RegExp(r'\s+'), ' ');

  Map<String, dynamic> toJson() => {
    'idCategory': id,
    'strCategory': name,
    'strCategoryThumb': img,
    'strCategoryDescription': description,
  };
}
