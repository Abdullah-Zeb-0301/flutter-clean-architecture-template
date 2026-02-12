import 'package:muebly/exports.dart';

class MueblyBottomSheet extends StatelessWidget {
  const MueblyBottomSheet.showSheet({
    required this.title,
    this.onTap,
    this.imagePath,
    this.buttonText,
    this.subtitle,
    this.richTextWidget,
    this.showTwoButtons = false,
    this.buttonOneText,
    this.buttonTwoText,
    this.buttonOneOnTap,
    this.buttonTwoOnTap,
    this.buttonOneColor,
    this.buttonTwoColor,
    this.buttonOnePrefix,
    this.buttonTwoPrefix,
    this.buttonTwoIsLoading = false,
    this.isLoading = false,
    this.buttonColor = Colors.blue,
    this.textBelowButton,
    this.onTapTextBelowButton,
    this.titleAlignment,
    this.bodyWidget,
    this.noteText,
    this.height,
    this.isError = false,
    this.isDismissible = true,
    this.onDismissed,
    super.key,
  });

  final String? imagePath;
  final String title;
  final String? subtitle;
  final Widget? richTextWidget;
  final String? buttonText;
  final VoidCallback? onTap;
  final bool isLoading;
  final Color buttonColor;
  final String? textBelowButton;
  final VoidCallback? onTapTextBelowButton;
  final Widget? bodyWidget;
  final bool showTwoButtons;
  final String? buttonOneText;
  final String? buttonTwoText;
  final VoidCallback? buttonOneOnTap;
  final VoidCallback? buttonTwoOnTap;
  final Color? buttonOneColor;
  final Color? buttonTwoColor;
  final Widget? buttonOnePrefix;
  final Widget? buttonTwoPrefix;
  final TextAlign? titleAlignment;
  final bool buttonTwoIsLoading;
  final String? noteText;
  final bool isError;
  final double? height;
  final bool isDismissible;
  final VoidCallback? onDismissed;

  static void show({
    required BuildContext context,
    required String title,
    String? imagePath,
    String? buttonText,
    VoidCallback? onTap,
    String? subtitle,
    Widget? richTextWidget,
    bool isLoading = false,
    Color buttonColor = Colors.blue,
    String? textBelowButton,
    VoidCallback? onTapTextBelowButton,
    bool showTwoButtons = false,
    String? buttonOneText,
    String? buttonTwoText,
    VoidCallback? buttonOneOnTap,
    VoidCallback? buttonTwoOnTap,
    Color? buttonOneColor,
    Color? buttonTwoColor,
    Widget? buttonOnePrefix,
    Widget? buttonTwoPrefix,
    TextAlign? titleAlignment,
    Widget? bodyWidget,
    bool buttonTwoIsLoading = false,
    String? noteText,
    double? height,
    bool isError = false,
    bool isDismissible = true,
    VoidCallback? onDismissed,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      isDismissible: isDismissible,
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width,
        minWidth: MediaQuery.of(context).size.width,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext modalContext) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (!isDismissible && onDismissed != null) {
              onDismissed();
            }
          },
          child: Padding(
            // Add padding equal to keyboard height to prevent keyboard from covering content
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(modalContext).viewInsets.bottom,
            ),
            child: SizedBox(
              height: height != null
                  ? MediaQuery.of(modalContext).size.height * height
                  : null,

              child: GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: MueblyBottomSheet.showSheet(
                  imagePath: imagePath,
                  title: title,
                  subtitle: subtitle,
                  richTextWidget: richTextWidget,
                  buttonText: buttonText,
                  onTap: onTap != null
                      ? () {
                          Navigator.of(modalContext).pop();
                          onTap();
                        }
                      : null,
                  isLoading: isLoading,
                  buttonColor: buttonColor,
                  textBelowButton: textBelowButton,
                  onTapTextBelowButton: onTapTextBelowButton,
                  showTwoButtons: showTwoButtons,
                  buttonOneText: buttonOneText,
                  buttonTwoText: buttonTwoText,
                  buttonOneOnTap: buttonOneOnTap != null
                      ? () {
                          Navigator.of(modalContext).pop();
                          buttonOneOnTap();
                        }
                      : null,
                  buttonTwoOnTap: buttonTwoOnTap != null
                      ? () {
                          Navigator.of(modalContext).pop();
                          buttonTwoOnTap();
                        }
                      : null,
                  buttonOneColor: buttonOneColor,
                  buttonTwoColor: buttonTwoColor,
                  buttonOnePrefix: buttonOnePrefix,
                  buttonTwoPrefix: buttonTwoPrefix,
                  titleAlignment: titleAlignment,
                  bodyWidget: bodyWidget,
                  buttonTwoIsLoading: buttonTwoIsLoading,
                  noteText: noteText,
                  isError: isError,
                  isDismissible: isDismissible,
                  onDismissed: onDismissed,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 6,
            width: 64,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          const SizedBox(height: 16),
          if (imagePath != null)
            SvgPicture.asset(
              imagePath!,
              height: 100,
            ),
          const SizedBox(height: 24),
          Text(
            title,
            style: isError
                ? context.h3.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.red,
                  )
                : context.h3.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
            textAlign: titleAlignment,
          ),
          const SizedBox(height: 12),
          if (richTextWidget != null)
            richTextWidget!
          else if (subtitle != null)
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: context.b2,
            ),
          if (noteText != null)
            Text(
              noteText!,
              textAlign: TextAlign.center,
              style: context.h1.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          if (bodyWidget != null) bodyWidget!,
          const SizedBox(height: 24),
          if (showTwoButtons) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: MueblyButton(
                    padding: const EdgeInsetsDirectional.symmetric(
                      vertical: 12,
                    ),
                    prefixIcon: buttonOnePrefix,
                    text: buttonOneText ?? '',
                    onPressed: buttonOneOnTap,
                    isLoading: isLoading,
                    backgroundColor: buttonOneColor ?? Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MueblyButton(
                    padding: const EdgeInsetsDirectional.symmetric(
                      vertical: 12,
                    ),
                    prefixIcon: buttonTwoPrefix,
                    text: buttonTwoText ?? '',
                    onPressed: buttonTwoOnTap,
                    isLoading: buttonTwoIsLoading,
                    backgroundColor: buttonTwoColor ?? Colors.blue,
                  ),
                ),
              ],
            ),
          ] else if (buttonText != null) ...[
            MueblyButton(
              padding: const EdgeInsetsDirectional.symmetric(
                vertical: 12,
              ),
              text: buttonText!,
              onPressed: onTap,
              isLoading: isLoading,
              backgroundColor: buttonColor,
            ),
          ],
          const SizedBox(height: 16),
          if (textBelowButton != null) ...[
            GestureDetector(
              onTap: onTapTextBelowButton,
              child: Text(
                textBelowButton ?? '',
                style: context.b2,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
