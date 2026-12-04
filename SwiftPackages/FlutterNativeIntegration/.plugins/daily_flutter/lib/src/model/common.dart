// © 2022 Daily, Co. All Rights Reserved

DateTime dateTimeFromJson(int timestamp) => DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
int? dateTimeToJson(DateTime? dateTime) {
  if (dateTime == null) return null;
  return dateTime.millisecondsSinceEpoch ~/ 1000;
}
