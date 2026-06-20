import 'package:intl/intl.dart';

extension DateTimeStringFormatting on String? {
  /// Parses API ISO Strings "2026-06-20T10:19:30+05:30" directly to "Jun 20, Sat"
  String toFormattedLogDate() {
    if (this == null || this!.trim().isEmpty) return '--/--';
    try {
      final parsed = DateTime.parse(this!).toLocal();
      return DateFormat('MMM dd, EEE').format(parsed);
    } catch (_) {
      // Robust structural fallback string splitting if ISO parse fails
      return this!.split('T').first;
    }
  }

  /// Parses API ISO Timestamps directly to local presentation standard "10:19 AM"
  String toFormattedLogTime() {
    if (this == null || this!.trim().isEmpty) return '--:--';
    try {
      final parsed = DateTime.parse(this!).toLocal();
      return DateFormat('hh:mm a').format(parsed);
    } catch (_) {
      return this!;
    }
  }
}