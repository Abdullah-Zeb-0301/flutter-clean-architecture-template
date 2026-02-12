import 'package:muebly/exports.dart';

class MueblyTextButton extends StatelessWidget {
  const MueblyTextButton({
    required this.onPressed,
    required this.text,
    this.textStyle,
    super.key,
  });

  final VoidCallback onPressed;
  final String text;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        splashFactory: NoSplash.splashFactory,
        foregroundColor: Colors.black,
        overlayColor: Colors.transparent,
      ),
      child: Text(
        text,
        style:
            textStyle ??
            context.b2.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
