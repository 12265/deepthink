class BlogTag {
  final String name;
  final String slug;

  BlogTag({
    required this.name,
    required this.slug,
  });

  factory BlogTag.fromJson(Map<String, dynamic> json) {
    return BlogTag(
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'slug': slug,
      };
}

class BlogModel {
  final String? id;
  final String? title;
  final String? slug;
  final String? categoryId;
  final String? image;
  final String? description;
  // final String? shortDescription;
  final String? createdAt;
  final String? updatedAt;
  final String? categoryName;
  final List<BlogTag> tags;

  BlogModel({
    this.id,
    this.title,
    this.slug,
    this.categoryId,
    this.image,
    this.description,
    // this.shortDescription,
    this.createdAt,
    this.updatedAt,
    this.categoryName,
    this.tags = const [],
  });

  BlogModel.fromJson(Map<String, dynamic> json)
      : id = json['id']?.toString() ?? '',
        title = json['title']?.toString() ?? '',
        slug = json['slug']?.toString() ?? '',
        categoryId = json['category_id']?.toString() ?? '',
        image = json['image']?.toString() ?? '',
        description = json['description']?.toString() ?? '',
        // shortDescription = json['short_description']?.toString() ?? '',
        createdAt = json['created_at']?.toString() ?? '',
        updatedAt = json['updated_at']?.toString() ?? '',
        categoryName = json['category_name']?.toString() ?? '',
        tags = (json['tags'] as List?)
                ?.map((tag) => BlogTag.fromJson(Map<String, dynamic>.from(tag)))
                .toList() ??
            [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'slug': slug,
        'category_id': categoryId,
        'image': image,
        'description': description,
        // 'short_description': shortDescription,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'category_name': categoryName,
        'tags': tags.map((tag) => tag.toJson()).toList(),
      };
}
