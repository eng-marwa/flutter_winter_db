import 'package:timeago/timeago.dart' as timeago;

class DateTimeManager {
  DateTimeManager._();

  static String currentDateTime() {
    return DateTime.now().toIso8601String();
  }

  static String formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);
      return timeago.format(dateTime);
    } catch (e) {
      return dateTimeString;
    }
  }
}
