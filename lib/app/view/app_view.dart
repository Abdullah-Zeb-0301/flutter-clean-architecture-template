import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:muebly/core/locale/cubit/locale_cubit.dart';
import 'package:muebly/go_router/exports.dart';
import 'package:muebly/l10n/arb/app_localizations.dart';
import 'package:muebly/l10n/localization_service.dart';
import 'package:toastification/toastification.dart';

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Phoenix(
      child: BlocProvider(
        create: (context) => LocaleCubit(context: context),
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, state) {
            return ToastificationWrapper(
              child: MaterialApp.router(
                routerConfig: AppRouter.router,
                theme: ThemeData(
                  scaffoldBackgroundColor: Colors.white,
                  textSelectionTheme: const TextSelectionThemeData(
                    cursorColor: Colors.black,
                    selectionColor: Colors.black12,
                    selectionHandleColor: Colors.blue,
                  ),
                  appBarTheme: const AppBarTheme(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                  ),
                  useMaterial3: true,
                ),
                locale: state.locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                debugShowCheckedModeBanner: false,
                builder: (context, child) {
                  Localization.init(context);
                  return child!;
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
