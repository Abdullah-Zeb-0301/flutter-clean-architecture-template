import 'package:muebly/exports.dart';

class RetryWidget extends StatelessWidget {
  const RetryWidget({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: context.b2.copyWith(
              color: Colors.red,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onRetry,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: Colors.blue),
              foregroundColor: Colors.white,
              backgroundColor: Colors.white, 
            ),
            child: Text(
              'Retry',
              style: context.b2.copyWith(
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
