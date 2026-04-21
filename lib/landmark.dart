
class Landmark {
  final String id;
  final String nameUz;
  final String nameEn;
  final String nameRu;
  final String descriptionUz;
  final String descriptionEn;
  final String descriptionRu;
  final double latitude;
  final double longitude;
  final String image;
  final String category;
  final double rating;

  Landmark({
    required this.id,
    required this.nameUz,
    required this.nameEn,
    required this.nameRu,
    required this.descriptionUz,
    required this.descriptionEn,
    required this.descriptionRu,
    required this.latitude,
    required this.longitude,
    required this.image,
    required this.category,
    required this.rating,
  });

  String getName(String languageCode) {
    switch (languageCode) {
      case 'uz':
        return nameUz;
      case 'en':
        return nameEn;
      case 'ru':
        return nameRu;
      default:
        return nameEn;
    }
  }

  String getDescription(String languageCode) {
    switch (languageCode) {
      case 'uz':
        return descriptionUz;
      case 'en':
        return descriptionEn;
      case 'ru':
        return descriptionRu;
      default:
        return descriptionEn;
    }
  }
}