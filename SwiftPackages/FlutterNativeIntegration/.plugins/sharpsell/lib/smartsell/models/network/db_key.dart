/// Mixin providing a [String] key for database storage of entities
/// whose primary key is a composite string.
mixin DbKeyString {
  String get key;
}

/// Mixin providing an [int] key for database storage of entities
/// whose primary key is a single integer.
mixin DbKeyInt {
  int get key;
}
