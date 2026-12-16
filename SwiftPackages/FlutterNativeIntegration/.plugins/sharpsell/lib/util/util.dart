
class Util {


  static double convertSecondsToMilliseconds({required int seconds}) {
    return seconds * 1000;
  }

  static String convertSecondsToHoursMinutes({required int timeInSecond}) {
    final Duration duration = Duration(seconds: timeInSecond);
    final int sec = timeInSecond % 60;
    final int min = (timeInSecond / 60).floor();
    final hours = duration.inHours;
    final minutes = min.toString().length <= 1 ? "0$min" : "$min";
    final seconds  = sec.toString().length <= 1 ? "0$sec" : "$sec";
    return "$minutes:$seconds";
  }

  static String convertMillisToHoursMinutesAndSeconds(int milliseconds) {
    final Duration duration = Duration(milliseconds: milliseconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    String twoDigits(int n) {
      if (n >= 10) return "$n";
      return "0$n";
    }

    if (hours == 0) {
      return "$minutes:${twoDigits(seconds)}";
    } else {
      return "$hours:$minutes:${twoDigits(seconds)}";
    }
  }


  static int getCurrentTime() {
    // UTC + 5h 30m => UTC + 19800000 milliseconds
    return DateTime.now().millisecondsSinceEpoch + 19800000;
  }

  static int getCurrentUTCTime() {
    return DateTime.now().millisecondsSinceEpoch;
  }


}
