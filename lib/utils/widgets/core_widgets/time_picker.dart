import 'package:flutter/cupertino.dart';
import 'package:muebly/exports.dart';

class MueblyTimePicker extends StatefulWidget {
  const MueblyTimePicker({
    required this.onTimeSelected,
    super.key,
    this.initialTime,
  });

  final dynamic Function(DateTime) onTimeSelected;

  final DateTime? initialTime;

  @override
  State<MueblyTimePicker> createState() => _MueblyTimePickerState();
}

class _MueblyTimePickerState extends State<MueblyTimePicker> {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return SizedBox(
      height: 200,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.time,
        initialDateTime: widget.initialTime ?? now,
        onDateTimeChanged: widget.onTimeSelected,
        backgroundColor: Colors.white,
      ),
    );
  }
}
