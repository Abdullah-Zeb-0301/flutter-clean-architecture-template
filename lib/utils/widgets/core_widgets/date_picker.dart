import 'package:flutter/cupertino.dart';
import 'package:muebly/exports.dart';

enum MueblyDatePickerMode {
  past, // Can't pick dates after now
  future, // Can't pick dates before now
}

class MueblyDatePicker extends StatefulWidget {
  const MueblyDatePicker({
    required this.onDateSelected,
    this.mode = MueblyDatePickerMode.past,
    super.key,
    this.firstDate,
    this.lastDate,
    this.initialDate,
  });

  final dynamic Function(DateTime) onDateSelected;
  final MueblyDatePickerMode mode;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTime? initialDate;

  @override
  State<MueblyDatePicker> createState() => _MueblyDatePickerState();
}

class _MueblyDatePickerState extends State<MueblyDatePicker> {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final firstDate = widget.mode == MueblyDatePickerMode.past
        ? widget.firstDate ?? DateTime(1900)
        : now;
    final lastDate = widget.mode == MueblyDatePickerMode.past
        ? now
        : widget.lastDate ?? DateTime(2100);

    final initialDate = widget.initialDate ?? now;
    final validInitialDate = initialDate.isBefore(firstDate)
        ? firstDate
        : initialDate.isAfter(lastDate)
        ? lastDate
        : initialDate;

    return SizedBox(
      height: 200,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.date,
        initialDateTime: validInitialDate,
        minimumDate: firstDate,
        maximumDate: lastDate,
        onDateTimeChanged: widget.onDateSelected,
        backgroundColor: Colors.white,
      ),
    );
  }
}
