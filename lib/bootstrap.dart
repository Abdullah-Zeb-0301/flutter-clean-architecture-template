import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:muebly/config/api_environment.dart';
import 'package:muebly/config/flavor_config.dart';
import 'package:muebly/core/di/injector.dart';
import 'package:muebly/firebase_options_dev.dart' as dev;
import 'package:muebly/firebase_options_prod.dart' as prod;
import 'package:timezone/data/latest_all.dart' as tz;

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  WidgetsFlutterBinding.ensureInitialized();

  // Initialize timezone database for timezone-aware calculations
  tz.initializeTimeZones();

  final flavor = FlavorConfig.instance.flavor;
  FirebaseOptions firebaseOptions;
  switch (flavor) {
    case Flavor.production:
      firebaseOptions = prod.DefaultFirebaseOptions.currentPlatform;
    case Flavor.development:
      firebaseOptions = dev.DefaultFirebaseOptions.currentPlatform;
    case Flavor.staging:
      firebaseOptions = dev.DefaultFirebaseOptions.currentPlatform;
  }

  await Firebase.initializeApp(
    options: firebaseOptions,
  );

  Bloc.observer = const AppBlocObserver();

  MapboxOptions.setAccessToken(ApiEnvironment.current.mapboxAPIKey);

  // Initialize Stripe
  Stripe.publishableKey = ApiEnvironment.current.stripePublishableKey;

  await Injector.setup();
  runApp(await builder());
}
