/// Single source of truth for store product IDs. Same string is configured
/// in App Store Connect and Google Play Console under these exact identifiers.
class MeegoProducts {
  MeegoProducts._();

  /// meego Pro — monthly subscription.
  static const String proMonthly = 'meego_pro_monthly';

  /// meego Pro — yearly subscription. Default plan in the paywall.
  static const String proYearly = 'meego_pro_yearly';

  /// All store-managed product identifiers, used for the in-app purchase
  /// query.
  static const Set<String> all = {proMonthly, proYearly};
}

/// A purchasable plan rendered on the paywall. Pricing strings are placeholders
/// shown until real localised pricing comes back from the store.
class MeegoPlan {
  const MeegoPlan({
    required this.productId,
    required this.title,
    required this.fallbackPrice,
    required this.fallbackInterval,
    required this.footnote,
    this.badge,
  });

  final String productId;
  final String title;
  final String fallbackPrice;
  final String fallbackInterval;
  final String footnote;
  final String? badge;
}

const List<MeegoPlan> kPlans = [
  MeegoPlan(
    productId: MeegoProducts.proYearly,
    title: 'Annual',
    fallbackPrice: '\$59.99',
    fallbackInterval: 'per year',
    footnote: '\$5 a month — best value',
    badge: 'SAVE 50%',
  ),
  MeegoPlan(
    productId: MeegoProducts.proMonthly,
    title: 'Monthly',
    fallbackPrice: '\$9.99',
    fallbackInterval: 'per month',
    footnote: 'Cancel any time',
  ),
];
