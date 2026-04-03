class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.nameAr,
    required this.subcategories,
    this.isActive = true,
  });

  final String id;
  final String nameAr;
  final List<String> subcategories;
  final bool isActive;
}
