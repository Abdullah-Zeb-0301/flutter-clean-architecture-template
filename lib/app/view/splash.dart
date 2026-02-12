
import 'package:muebly/exports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Add a small delay to let the splash screen render properly
    // Then check navigation after a minimum duration
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(AssetPaths.splashLogo),
      ),
    );
  }
}
