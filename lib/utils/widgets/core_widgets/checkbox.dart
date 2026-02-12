import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muebly/constants/asset_paths.dart'; // Adjust path if needed

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    required this.value,
    required this.onChanged,
    super.key,
    this.borderColor,
    this.checkColor,
    this.size = 20,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color? borderColor;
  final Color? checkColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: value ? Colors.white : Colors.transparent,
          border: Border.all(
            color: borderColor ?? Colors.grey,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: value
            ? Padding(
                padding: const EdgeInsets.all(3),
                child: SvgPicture.asset(
                  AssetPaths.checkIcon,
                  colorFilter: const ColorFilter.mode(
                    Colors.blue,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
