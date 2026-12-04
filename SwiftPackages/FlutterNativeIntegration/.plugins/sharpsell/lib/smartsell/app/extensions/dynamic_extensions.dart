extension DynamicHelpers on dynamic {
  static T? coerce<T>(dynamic text) {
    if (text == null) return null;
    if (text is T) return text;

    final str = text.toString();

    if (T == int) return int.tryParse(str) as T?;
    if (T == double) return double.tryParse(str) as T?;
    if (T == bool) return (str.toUpperCase() == 'TRUE' || str.toUpperCase() == 'YES') as T?;
    if (T == DateTime) return DateTime.tryParse(str) as T?;
    if (T == String) return str as T;

    print('attempted to coerce $text as $T, returning null');
    return null;
  }

  String? get tryString => coerce<String>(this);
  Map? get tryMap => coerce<Map>(this);
  int? get tryInt => coerce<int>(this);
  double? get tryDouble => coerce<double>(this);
  DateTime? get tryDateTime => coerce<DateTime>(this);
  bool? get tryBool => coerce<bool>(this);
}