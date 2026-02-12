import 'package:intl/intl.dart';
import 'package:muebly/exports.dart';

class NotificationDateSeparator extends StatelessWidget {
  const NotificationDateSeparator({
    required this.date,
    super.key,
  });

  final DateTime date;

  String _formatDateLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) {
      return 'Today';
    } else if (dateOnly == yesterday) {
      return 'Yesterday';
    } else if (now.difference(dateOnly).inDays < 7) {
      return DateFormat('EEEE').format(date);
    } else {
      return DateFormat('MMMM d, yyyy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Center(
        child: Text(
          textAlign: TextAlign.center,
          _formatDateLabel(date),
          style: context.b2.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}

/// Returns true if a date separator should be shown before the notification
/// at [index] in the [notifications] list.
bool shouldShowDateSeparator(
  List<dynamic> notifications,
  int index,
  DateTime Function(dynamic) getDate,
) {
  if (index == 0) return true;

  final currentDate = getDate(notifications[index]);
  final previousDate = getDate(notifications[index - 1]);

  return !_isSameDay(currentDate, previousDate);
}

bool _isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
