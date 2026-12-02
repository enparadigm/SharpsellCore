/// Callable builder of `String? Function(String?)` rules for text fields.
///
/// Pass the instance as `validator:`. Cascade (`..`) and fluent chaining both
/// work because each rule method returns `this`. First failing rule wins.
///
/// Empty values skip remaining rules unless [required] was added — same as
/// Laravel / typical form builders — so optional fields do not need a flag.
///
/// ```dart
/// validator: TextFieldValidators()
///   ..required()
///   ..minLength(2)
///   ..maxLength(200)
///   ..custom((value) => /* extra rule */),
/// ```
class TextFieldValidators {
  final List<String? Function(String value)> _rules = <String? Function(String)>[];
  bool _isRequired = false;

  num? _minNumber;
  num? _maxNumber;
  bool _minNumberIsCurrency = false;
  bool _maxNumberIsCurrency = false;
  String? _minNumberMessage;
  String? _maxNumberMessage;
  bool _hasNumberRule = false;

  /// Fails when the trimmed value is null or empty.
  TextFieldValidators required({String? message}) {
    _isRequired = true;
    _rules.add((String value) {
      if (value.isEmpty) {
        return message ?? "Can't be empty";
      }
      return null;
    });
    return this;
  }

  /// Fails when the trimmed value is shorter than [min].
  TextFieldValidators minLength(int min, {String? message}) {
    _rules.add((String value) {
      if (value.length < min) {
        return message ?? 'Minimum character length should be above $min';
      }
      return null;
    });
    return this;
  }

  /// Fails when the trimmed value is longer than [max].
  TextFieldValidators maxLength(int max, {String? message}) {
    _rules.add((String value) {
      if (value.length > max) {
        return message ?? 'Maximum character length should be below $max';
      }
      return null;
    });
    return this;
  }

  /// Fails when the value is not a number or is below [min].
  ///
  /// When [maxNumber] is also set and neither bound has a custom [message],
  /// out-of-range and parse errors use the combined SharpSell copy.
  TextFieldValidators minNumber(
    num min, {
    String? message,
    bool isCurrency = false,
  }) {
    _minNumber = min;
    _minNumberIsCurrency = isCurrency;
    _minNumberMessage = message;
    _ensureNumberRule();
    return this;
  }

  /// Fails when the value is not a number or is above [max].
  TextFieldValidators maxNumber(
    num max, {
    String? message,
    bool isCurrency = false,
  }) {
    _maxNumber = max;
    _maxNumberIsCurrency = isCurrency;
    _maxNumberMessage = message;
    _ensureNumberRule();
    return this;
  }

  /// Extra rule on top of the chain. Receives the already-trimmed value.
  /// Runs only if every earlier rule passed.
  TextFieldValidators custom(String? Function(String value) validate) {
    _rules.add(validate);
    return this;
  }

  /// Runs the chain. Assign this instance to `validator:`.
  String? call(String? value) {
    final String text = (value ?? '').trim();
    if (!_isRequired && text.isEmpty) {
      return null;
    }
    for (final String? Function(String) rule in _rules) {
      final String? error = rule(text);
      if (error != null) {
        return error;
      }
    }
    return null;
  }

  void _ensureNumberRule() {
    if (_hasNumberRule) {
      return;
    }
    _hasNumberRule = true;
    _rules.add(_validateNumber);
  }

  String? _validateNumber(String value) {
    final num? parsed = num.tryParse(value);
    final num? min = _minNumber;
    final num? max = _maxNumber;
    if (parsed == null) {
      return _numberError(isMinFailure: min != null);
    }
    if (min != null && parsed < min) {
      return _minNumberMessage ?? _numberError(isMinFailure: true);
    }
    if (max != null && parsed > max) {
      return _maxNumberMessage ?? _numberError(isMinFailure: false);
    }
    return null;
  }

  String? _numberError({required bool isMinFailure}) {
    final num? min = _minNumber;
    final num? max = _maxNumber;
    if (min != null && max != null) {
      final String minLabel = _formatNumber(min, _minNumberIsCurrency);
      final String maxLabel = _formatNumber(max, _maxNumberIsCurrency);
      return 'Min value should be $minLabel and Max value should be $maxLabel';
    }
    if (isMinFailure && min != null) {
      return 'Min value should be ${_formatNumber(min, _minNumberIsCurrency)}';
    }
    if (max != null) {
      return 'Max value should be ${_formatNumber(max, _maxNumberIsCurrency)}';
    }
    if (min != null) {
      return 'Min value should be ${_formatNumber(min, _minNumberIsCurrency)}';
    }
    return 'Enter a valid number';
  }

  static String _formatNumber(num value, bool isCurrency) {
    final String digits = value % 1 == 0 ? value.toInt().toString() : value.toString();
    return isCurrency ? '₹$digits' : digits;
  }
}
