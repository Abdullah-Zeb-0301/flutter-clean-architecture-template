import 'package:device_preview/device_preview.dart';
import 'package:muebly/app/app.dart';
import 'package:muebly/bootstrap.dart';
import 'package:muebly/config/flavor_config.dart';

void main() {
  FlavorConfig(flavor: Flavor.staging);

  bootstrap(
    () => DevicePreview(
      builder: (context) => const App(),
    ),
  );
}
