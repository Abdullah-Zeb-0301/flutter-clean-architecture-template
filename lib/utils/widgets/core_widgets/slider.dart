import 'package:flutter/material.dart';
import 'package:muebly/constants/app_text_style.dart';

class MueblySlider extends StatefulWidget {
  const MueblySlider({
    super.key,
    this.initialValue = 1,
    this.onChanged,
  });

  final double initialValue;
  final ValueChanged<double>? onChanged;

  @override
  State<MueblySlider> createState() => _MueblySliderState();
}

class _MueblySliderState extends State<MueblySlider> {
  late double _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Fees',
              style: context.t1.copyWith(
                fontWeight: FontWeight.w800,
                color: Colors.black,
                fontSize: 16,
              ),
            ),
            const Spacer(),
            Text(
              'Amount: \$ ${_value.toInt()}',
              style: context.t1.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: SliderTheme(
            data: SliderThemeData(
              thumbSize: WidgetStateProperty.all(const Size(13, 13)),
              activeTrackColor: Colors.blue,
              trackHeight: 4,
              inactiveTrackColor: Colors.grey,
              thumbColor: Colors.blue,
              overlayColor: Colors.blue.withValues(alpha: 0.1),
            ),
            child: Slider(
              divisions: 500,
              value: _value,
              min: 1,
              max: 500,
              onChanged: (value) {
                setState(() => _value = value);
                widget.onChanged?.call(value);
              },
            ),
          ),
        ),
      ],
    );
  }
}
