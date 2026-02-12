import 'package:muebly/exports.dart';

class MueblySwitch extends StatelessWidget {
  const MueblySwitch({
    required this.switchValue,
    required this.onSwitchChanged,
    this.title,
    this.backgroundColor,
    super.key,
  });

  final String? title;
  final bool switchValue;
  final ValueChanged<bool> onSwitchChanged;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (title != null)
            Text(
              title!,
              style: context.b1.copyWith(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          Transform.scale(
            scale: 0.75,
            child: Switch(
              value: switchValue,
              onChanged: onSwitchChanged,
              activeTrackColor: Colors.blue,
              inactiveTrackColor: Colors.grey,
              inactiveThumbColor: Colors.white,
              trackOutlineColor: WidgetStateProperty.all(
                Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
