import 'package:muebly/exports.dart';

class MueblyTile extends StatelessWidget {
  const MueblyTile({
    required this.label,
    super.key,
    this.showIcon = false,
    this.onTap,
    this.iconPath,
  });
  final String label;
  final bool showIcon;
  final VoidCallback? onTap;
  final String? iconPath;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(44),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            if (showIcon)
              if (iconPath!.contains('svg'))
                SvgPicture.asset(iconPath!)
              else
                Image.asset(iconPath!),
          ],
        ),
      ),
    );
  }
}
