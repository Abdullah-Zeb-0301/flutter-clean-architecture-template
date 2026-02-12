import 'package:muebly/exports.dart';

class MueblyIconButton extends StatelessWidget {
  const MueblyIconButton({
    this.icon,
    this.onPressed,
    this.backgroundColor = Colors.blue,
    this.iconColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(50)),
    this.borderColor = Colors.transparent,
    this.iconSize = 24.0,
    this.splashColor = Colors.black12,
    this.outsidePadding = EdgeInsetsDirectional.zero,
    this.iconPadding,
    this.borderWidth = 1,
    this.isLoading = false,
    super.key,
  });

  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color? iconColor;
  final BorderRadiusGeometry borderRadius;
  final Color borderColor;
  final double iconSize;
  final Color splashColor;
  final Widget? icon;
  final double? iconPadding;
  final EdgeInsetsDirectional outsidePadding;
  final bool isLoading;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: outsidePadding,
      child: IconButton(
        onPressed: isLoading == true ? null : onPressed ?? () => context.pop(),
        icon: isLoading
            ? const Padding(
                padding: EdgeInsetsDirectional.all(18),
                child: LoadingWidget(
                  size: 18,
                ),
              )
            : icon ?? const SizedBox(),
        color: iconColor,
        style: IconButton.styleFrom(
          padding: EdgeInsetsDirectional.all(iconPadding ?? 0),
          backgroundColor: backgroundColor,
          shape: CircleBorder(
            side: BorderSide(
              color: borderColor,
              width: borderWidth,
            ),
          ),
        ),
      ),
    );
  }
}
