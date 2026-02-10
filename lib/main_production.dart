import 'package:muebly/app/app.dart';
import 'package:muebly/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
