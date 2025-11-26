class Property {
  final String id;
  final String landlordId;
  final String name;
  final String location;
  final String description;
  final List<String> images;
  final int createdAt;

  Property({
    required this.id,
    required this.landlordId,
    required this.name,
    required this.location,
    required this.description,
    required this.images,
    required this.createdAt,
  });
}
