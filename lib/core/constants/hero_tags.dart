/// Tags shared by the two ends of each Hero flight.
///
/// A tag must be unique within a single route, and identical on both routes.
abstract class HeroTags {
  HeroTags._();

  static const String brandBadge = 'brand-badge';
  static const String primaryAction = 'primary-action';

  static String productImage(int productId) => 'product-image-$productId';
  static String productPrice(int productId) => 'product-price-$productId';
}
