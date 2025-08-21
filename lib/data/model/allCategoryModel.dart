class AllCategoryModel {
  final String? id;
  final String? name;
  final String? image;

  AllCategoryModel({
    this.id,
    this.name,
    this.image,
  });

  AllCategoryModel.fromJson(Map<String, dynamic> json)
      : id = json['id']?.toString() ?? '',
        name = json['name']?.toString() ?? '',
        image = json['image']?.toString() ?? '';

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'image': image};
}
