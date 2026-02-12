import 'package:muebly/exports.dart';
import 'package:toastification/toastification.dart';

class ToastHelper {
  static void showErrorToast(String message) {
    toastification.show(
      backgroundColor: Colors.red,
      borderSide: const BorderSide(
        color: Colors.red,
      ),
      showIcon: false,
      description: Row(
        children: [
          SvgPicture.asset(
            AssetPaths.errorIcon,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      type: ToastificationType.error,
      autoCloseDuration: const Duration(seconds: 4),
      alignment: Alignment.topCenter,
      closeButton: const ToastCloseButton(
        showType: CloseButtonShowType.onHover,
      ),
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
      borderRadius: BorderRadius.circular(56),
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  static void showSuccessToast(String message) {
    toastification.show(
      showIcon: false,
      description: Row(
        children: [
          SvgPicture.asset(
            AssetPaths.checkMarkCircleIcon,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.green,
      borderSide: const BorderSide(
        color: Colors.green,
      ),
      type: ToastificationType.success,
      autoCloseDuration: const Duration(seconds: 2),
      alignment: Alignment.topCenter,
      showProgressBar: false,
      closeButton: const ToastCloseButton(
        showType: CloseButtonShowType.onHover,
      ),
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
      borderRadius: BorderRadius.circular(56),
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  static void showInfoToast(String message) {
    toastification.show(
      backgroundColor: Colors.yellow,
      borderSide: const BorderSide(
        color: Colors.yellow,
      ),
      showIcon: false,
      description: Row(
        children: [
          SvgPicture.asset(
            AssetPaths.infoIcon,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      type: ToastificationType.info,
      autoCloseDuration: const Duration(seconds: 2),
      alignment: Alignment.topCenter,
      showProgressBar: false,
      closeOnClick: false,
      closeButton: const ToastCloseButton(
        showType: CloseButtonShowType.none,
      ),
      pauseOnHover: true,
      dragToClose: true,
      borderRadius: BorderRadius.circular(56),
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  static void showCustomToast(String message) {
    toastification.show(
      type: ToastificationType.success,
      style: ToastificationStyle.flat,
      autoCloseDuration: const Duration(seconds: 5),
      title: const Text('Hello, World!'),
      description: RichText(
        text: const TextSpan(text: 'This is a sample toast message. '),
      ),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      icon: const Icon(Icons.check),
      showIcon: true,
      // show or hide the icon
      primaryColor: Colors.green,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 16,
      ),
      margin: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      closeButton: const ToastCloseButton(
        showType: CloseButtonShowType.none,
      ),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
        ),
      ],
      showProgressBar: true,
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: true,
    );
  }
}
