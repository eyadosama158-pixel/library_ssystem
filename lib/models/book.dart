class Book {
  final int id;
  String title;
  double price;
  int publicationYear;
  int availableCopies;
  int totalCopies;
  int authorId;
  int categoryId;
  String? imageUrl;

  Book({
    required this.id,
    required this.title,
    required this.price,
    required this.publicationYear,
    required this.availableCopies,
    required this.totalCopies,
    required this.authorId,
    required this.categoryId,
    this.imageUrl,
  });

  Book copyWith({
    int? id,
    String? title,
    double? price,
    int? publicationYear,
    int? availableCopies,
    int? totalCopies,
    int? authorId,
    int? categoryId,
    String? imageUrl,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      publicationYear: publicationYear ?? this.publicationYear,
      availableCopies: availableCopies ?? this.availableCopies,
      totalCopies: totalCopies ?? this.totalCopies,
      authorId: authorId ?? this.authorId,
      categoryId: categoryId ?? this.categoryId,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
