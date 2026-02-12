
import 'package:muebly/app/app.dart';
import 'package:muebly/bootstrap.dart';
import 'package:muebly/config/flavor_config.dart';

void main() {
  FlavorConfig(flavor: Flavor.development);
  bootstrap(
    () => const App(),
  );
}
