enum FilterOperatorsEnum {
  equals,
  notEquals,
  greaterThan,
  lessThan,
  greaterThanEqualTo,
  lessThanEqualTo,
  intIsIn,
  intIsNotIn,
  contains,
  iContains,
  isnull,
  isNotnull,
}

extension FilterOperatorsValue on FilterOperatorsEnum {
  String get value {
    switch (this) {
      case FilterOperatorsEnum.equals:
        return '=';
      case FilterOperatorsEnum.notEquals:
        return '!=';
      case FilterOperatorsEnum.greaterThan:
        return '>';
      case FilterOperatorsEnum.lessThan:
        return '<';
      case FilterOperatorsEnum.greaterThanEqualTo:
        return '>=';
      case FilterOperatorsEnum.lessThanEqualTo:
        return '<=';
      case FilterOperatorsEnum.intIsIn:
        return 'in';
      case FilterOperatorsEnum.intIsNotIn:
        return 'nin';
      case FilterOperatorsEnum.contains:
        return 'contains';
      case FilterOperatorsEnum.iContains:
        return 'icontains';
      case FilterOperatorsEnum.isnull:
        return 'isnull';
      case FilterOperatorsEnum.isNotnull:
        return 'isNotnull';
    }
  }
}
