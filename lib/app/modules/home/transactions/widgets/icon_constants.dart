class IconCategory {
  static const String imagePath = 'assets/icons';

  static const String bill = "$imagePath/bill.svg";
  static const String bike = "$imagePath/bike.svg";
  static const String food = "$imagePath/food.svg";
  static const String mobile = "$imagePath/mobile.svg";
  static const String movie = "$imagePath/movie.svg";
  static const String rent = "$imagePath/rent.svg";
  static const String shopping = "$imagePath/shopping.svg";
  static const String travel = "$imagePath/travel.svg";
  static const String salary = "$imagePath/salary.svg";
  static const String cashback = "$imagePath/cashback.svg";
  static const String business = "$imagePath/price.svg";
  static const String other = "$imagePath/other.svg";

  static final Map<String, String> _iconMap = {
    'bill': bill,
    'bike': bike,
    'food': food,
    'mobile': mobile,
    'movie': movie,
    'rent': rent,
    'shopping': shopping,
    'travel': travel,
    'salary': salary,
    'cashback': cashback,
    'business': business,
  };

  static String getIcon(String category) {
    final key = category.toLowerCase().trim();
    return _iconMap.entries
        .firstWhere(
          (entry) => key.contains(entry.key),
      orElse: () => const MapEntry('other', other),
    )
        .value;
  }
}
