
import 'dart:math';

/// A utility class that provides helper methods for working with numbers.
///
/// This class contains static methods that can be used without creating an instance
/// of the class.
class NumberHelpers {

  /// Generates a random integer within the specified range (inclusive).
  ///
  /// The [min] parameter defines the lower bound of the range.
  /// The [max] parameter defines the upper bound of the range.
  ///
  /// Both [min] and [max] are included in the possible values that can be returned.
  ///
  /// Example:
  /// ```dart
  /// // Generate a random number between 1 and 10 (inclusive)
  /// int randomValue = NumberHelpers.getRandomInt(1, 10);
  /// ```
  ///
  /// Returns a random integer between [min] and [max], inclusive.
  static int getRandomInt(int min, int max) {
    final random = Random();
    // nextInt(n) returns a value from 0 to n-1, so we add min to it
    return min + random.nextInt(max - min + 1);
  }

  /// Converts a value from a given range to a percentage (0-100).
  ///
  /// This function takes a [value] and converts it to a percentage based on its
  /// position within the range defined by [minValue] and [maxValue].
  ///
  /// Parameters:
  /// - [value]: The value to convert to a percentage.
  /// - [minValue]: The minimum value of the range (corresponds to 0%).
  /// - [maxValue]: The maximum value of the range (corresponds to 100%).
  ///
  /// Returns:
  /// A double representing the percentage (0-100) of where the value falls in the range,
  /// rounded to 2 decimal places.
  ///
  /// Examples:
  /// ```dart
  /// convertToPercentage(2.5, 0, 5) // Returns 50.0
  static double convertToPercentage(double value, double minValue, double maxValue) {
    // Handle edge cases
    if (minValue == maxValue) {
      return 0; // Avoid division by zero
    }

    // Ensure value is within range
    double clampedValue = value;
    if (value < minValue) {
      clampedValue = minValue;
    } else if (value > maxValue) {
      clampedValue = maxValue;
    }

    // Calculate percentage
    double percentage = ((clampedValue - minValue) / (maxValue - minValue)) * 100;

    // Round to 2 decimal places for precision
    return double.parse(percentage.toStringAsFixed(2));
  }
}
