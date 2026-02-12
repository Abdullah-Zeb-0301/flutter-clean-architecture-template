import 'package:muebly/exports.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Configuration class for URL matching in WebView
class WebViewUrlMatcher {
  const WebViewUrlMatcher({
    required this.patterns,
    this.onMatch,
    this.preventNavigation = true,
  });

  /// Patterns to match against URLs
  final List<String> patterns;

  /// Callback when URL matches any pattern
  final VoidCallback? onMatch;

  /// Whether to prevent navigation when URL matches
  final bool preventNavigation;

  /// Check if the given URL matches any of the patterns
  bool matches(String url) {
    return patterns.any((pattern) => url.contains(pattern));
  }
}

/// Reusable WebView widget with extensive customization options
class MueblyWebView extends StatefulWidget {
  const MueblyWebView({
    required this.url,
    required this.title,
    super.key,
    this.urlMatchers = const [],
    this.onClose,
    this.onPageStarted,
    this.onPageFinished,
    this.onUrlChange,
    this.customNavigationDelegate,
    this.showCloseButton = true,
    this.closeButtonWidget,
    this.headerBuilder,
    this.backgroundColor,
    this.loadingWidget,
    this.javaScriptMode = JavaScriptMode.unrestricted,
    this.showHeader = true,
    this.userAgent,
  });

  /// The URL to load in the WebView
  final String url;

  /// Title to display in the header
  final String title;

  /// URL matchers for handling specific URL patterns
  final List<WebViewUrlMatcher> urlMatchers;

  /// Callback when the close button is tapped
  final VoidCallback? onClose;

  /// Callback when a page starts loading
  final void Function(String url)? onPageStarted;

  /// Callback when a page finishes loading
  final void Function(String url)? onPageFinished;

  /// Callback when URL changes
  final void Function(UrlChange change)? onUrlChange;

  /// Custom navigation delegate (overrides default behavior)
  final NavigationDelegate? customNavigationDelegate;

  /// Whether to show the close button
  final bool showCloseButton;

  /// Custom close button widget
  final Widget? closeButtonWidget;

  /// Custom header builder (overrides default header)
  final Widget Function(BuildContext context, VoidCallback? onClose)?
  headerBuilder;

  /// Background color of the WebView container
  final Color? backgroundColor;

  /// Custom loading widget
  final Widget? loadingWidget;

  /// JavaScript mode for the WebView
  final JavaScriptMode javaScriptMode;

  /// Whether to show the default header
  final bool showHeader;

  /// Optional user agent string
  final String? userAgent;

  @override
  State<MueblyWebView> createState() => _MueblyWebViewState();
}

class _MueblyWebViewState extends State<MueblyWebView> {
  WebViewController? _controller;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _controller = WebViewController()..setJavaScriptMode(widget.javaScriptMode);

    // Set user agent if provided
    if (widget.userAgent != null) {
      _controller!.setUserAgent(widget.userAgent);
    }

    // Set navigation delegate
    if (widget.customNavigationDelegate != null) {
      _controller!.setNavigationDelegate(widget.customNavigationDelegate!);
    } else {
      _controller!.setNavigationDelegate(_buildDefaultNavigationDelegate());
    }

    // Load the URL
    _controller!.loadRequest(Uri.parse(widget.url));
  }

  NavigationDelegate _buildDefaultNavigationDelegate() {
    return NavigationDelegate(
      onPageStarted: (String url) {
        _checkUrlMatchers(url);
        widget.onPageStarted?.call(url);
      },
      onPageFinished: (String url) {
        _checkUrlMatchers(url);
        widget.onPageFinished?.call(url);
      },
      onUrlChange: (UrlChange change) {
        final currentUrl = change.url ?? '';
        _checkUrlMatchers(currentUrl);
        widget.onUrlChange?.call(change);
      },
      onNavigationRequest: (NavigationRequest request) {
        // Check URL matchers
        for (final matcher in widget.urlMatchers) {
          if (matcher.matches(request.url)) {
            matcher.onMatch?.call();
            return matcher.preventNavigation
                ? NavigationDecision.prevent
                : NavigationDecision.navigate;
          }
        }
        return NavigationDecision.navigate;
      },
    );
  }

  void _checkUrlMatchers(String url) {
    for (final matcher in widget.urlMatchers) {
      if (matcher.matches(url)) {
        matcher.onMatch?.call();
      }
    }
  }

  void _handleClose() {
    widget.onClose?.call();
  }

  Widget _buildDefaultHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      color: widget.backgroundColor ?? Colors.white,
      child: Row(
        children: [
          if (widget.showCloseButton)
            widget.closeButtonWidget ??
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: _handleClose,
                ),
          if (widget.showCloseButton) const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: widget.backgroundColor ?? Colors.white,
      child: Column(
        children: [
          if (widget.showHeader)
            widget.headerBuilder?.call(context, _handleClose) ??
                _buildDefaultHeader(),
          Expanded(
            child: _controller != null
                ? WebViewWidget(controller: _controller!)
                : widget.loadingWidget ?? const Center(child: LoadingWidget()),
          ),
        ],
      ),
    );
  }
}
