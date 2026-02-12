import 'package:flutter/services.dart';
import 'package:muebly/exports.dart';

PreferredSizeWidget mueblyAppBar({
  required BuildContext context,
  required String title,
  VoidCallback? leadingAction,
  List<Widget>? actions,
  bool? showBackButton = true,
}) {
  return AppBar(
    backgroundColor: Colors.white,
    flexibleSpace: Container(color: Colors.white),
    elevation: 0,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    forceMaterialTransparency: true,
    centerTitle: false,
    titleSpacing: 0,
    automaticallyImplyLeading: showBackButton ?? false,
    title: Text(
      title,
      style: context.b1.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    ),
    actionsPadding: const EdgeInsets.symmetric(horizontal: 24),
    actions: actions,
  );
}
