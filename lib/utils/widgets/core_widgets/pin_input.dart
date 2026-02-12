import 'package:flutter/services.dart';
import 'package:muebly/exports.dart';

/// Configuration for a PIN box's appearance.
class MueblyPinTheme {
  const MueblyPinTheme({
    this.height = 61,
    this.width = 72,
    this.borderRadius = 60,
    this.borderWidth = 1.5,
    this.borderColor,
    this.backgroundColor,
    this.textStyle,
  });

  /// Height of the PIN box.
  final double height;

  /// Width of the PIN box.
  final double width;

  /// Border radius of the PIN box.
  final double borderRadius;

  /// Border width of the PIN box.
  final double borderWidth;

  /// Border color. If null, uses default theme colors.
  final Color? borderColor;

  /// Background color. If null, uses AppColors.textFieldBackground.
  final Color? backgroundColor;

  /// Text style for the digit. If null, uses default theme styles.
  final TextStyle? textStyle;

  /// Creates a copy with the given fields replaced.
  MueblyPinTheme copyWith({
    double? height,
    double? width,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    Color? backgroundColor,
    TextStyle? textStyle,
  }) {
    return MueblyPinTheme(
      height: height ?? this.height,
      width: width ?? this.width,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textStyle: textStyle ?? this.textStyle,
    );
  }
}

/// A customizable PIN input widget that allows editing any digit position.
///
/// Unlike traditional PIN inputs that only allow sequential entry/deletion,
/// this widget allows users to tap on any digit position and edit it directly.
class MueblyPinInput extends StatefulWidget {
  const MueblyPinInput({
    required this.controller,
    this.length = 4,
    this.validator,
    this.autofocus = false,
    this.onCompleted,
    this.onChanged,
    this.defaultPinTheme,
    this.focusedPinTheme,
    this.errorPinTheme,
    this.spacing,
    super.key,
  });

  /// Controller to get/set the PIN value.
  final TextEditingController controller;

  /// Number of PIN digits. Defaults to 4.
  final int length;

  /// Validator function for the PIN.
  final String? Function(String?)? validator;

  /// Whether to autofocus the first field on mount.
  final bool autofocus;

  /// Callback when all digits are entered.
  final void Function(String)? onCompleted;

  /// Callback when the PIN value changes.
  final void Function(String)? onChanged;

  /// Theme for PIN boxes in default state.
  final MueblyPinTheme? defaultPinTheme;

  /// Theme for PIN boxes in focused state.
  final MueblyPinTheme? focusedPinTheme;

  /// Theme for PIN boxes in error state.
  final MueblyPinTheme? errorPinTheme;

  /// Spacing between PIN boxes. If null, uses spaceBetween.
  final double? spacing;

  @override
  State<MueblyPinInput> createState() => _MueblyPinInputState();
}

class _MueblyPinInputState extends State<MueblyPinInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String? _errorText;
  int? _focusedIndex;

  // Default themes
      MueblyPinTheme get _defaultTheme =>
      widget.defaultPinTheme ??
      const MueblyPinTheme(
        borderColor: Colors.grey,
        backgroundColor: Colors.grey,
      );

  MueblyPinTheme get _focusedTheme =>
      widget.focusedPinTheme ??
        const MueblyPinTheme(
        borderColor: Colors.grey,
        backgroundColor: Colors.grey,
      );

  MueblyPinTheme get _errorTheme =>
      widget.errorPinTheme ??
      const MueblyPinTheme(
        borderColor: Colors.red,
        backgroundColor: Colors.grey,
      );

  @override
  void initState() {
    super.initState();
    _initControllers();
    _syncFromMainController();

    // Listen to external controller changes
    widget.controller.addListener(_syncFromMainController);

    // Auto-focus first field if requested
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _focusNodes.isNotEmpty) {
          _focusNodes[0].requestFocus();
        }
      });
    }
  }

  void _initControllers() {
    _controllers = List.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List.generate(widget.length, (index) {
      final node = FocusNode();
      node.addListener(() {
        if (mounted) {
          setState(() {
            _focusedIndex = node.hasFocus ? index : _focusedIndex;
          });
        }
      });
      return node;
    });
  }

  void _syncFromMainController() {
    if (!mounted) return;

    final text = widget.controller.text;
    for (var i = 0; i < widget.length; i++) {
      final char = i < text.length ? text[i] : '';
      if (_controllers[i].text != char) {
        _controllers[i].text = char;
      }
    }
    setState(() {});
  }

  void _syncToMainController() {
    final pin = _controllers.map((c) => c.text).join();
    if (widget.controller.text != pin) {
      widget.controller.text = pin;
      widget.onChanged?.call(pin);

      // Check if completed
      if (pin.length == widget.length &&
          pin.split('').every((c) => c.isNotEmpty)) {
        widget.onCompleted?.call(pin);
      }
    }
  }

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      // Handle paste - distribute digits across fields
      _handlePaste(value, index);
      return;
    }

    // Update the controller and sync
    _syncToMainController();

    // Move to next field if a digit was entered
    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _handlePaste(String value, int startIndex) {
    final digits = value.replaceAll(RegExp('[^0-9]'), '');
    for (
      var i = 0;
      i < digits.length && (startIndex + i) < widget.length;
      i++
    ) {
      _controllers[startIndex + i].text = digits[i];
    }
    _syncToMainController();

    // Focus appropriate field after paste
    final nextIndex = startIndex + digits.length;
    if (nextIndex < widget.length) {
      _focusNodes[nextIndex].requestFocus();
    } else {
      _focusNodes[widget.length - 1].unfocus();
    }
  }

  void _onKeyEvent(int index, KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        // Move to previous field and clear it
        _controllers[index - 1].clear();
        _focusNodes[index - 1].requestFocus();
        _syncToMainController();
      } else if (_controllers[index].text.isNotEmpty) {
        // Clear current field
        _controllers[index].clear();
        _syncToMainController();
      }
    }
  }

  String? _validate() {
    final pin = _controllers.map((c) => c.text).join();
    final error = widget.validator?.call(pin);
    setState(() {
      _errorText = error;
    });
    return error;
  }

  MueblyPinTheme _getThemeForIndex(int index) {
    if (_errorText != null) {
      return _errorTheme;
    }
    if (_focusedIndex == index && _focusNodes[index].hasFocus) {
      return _focusedTheme;
    }
    return _defaultTheme;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncFromMainController);
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (_) => _validate(),
      builder: (formState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: widget.spacing != null
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.spaceBetween,
              children: List.generate(widget.length, (index) {
                final theme = _getThemeForIndex(index);
                final hasError = _errorText != null;

                return Padding(
                  padding: EdgeInsets.only(
                    right: widget.spacing != null && index < widget.length - 1
                        ? widget.spacing!
                        : 0,
                  ),
                  child: _PinBox(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    theme: theme,
                    hasError: hasError,
                    onChanged: (value) => _onDigitChanged(index, value),
                    onKeyEvent: (event) => _onKeyEvent(index, event),
                  ),
                );
              }),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorText!,
                style: context.b2.copyWith(
                  color: Colors.red,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Individual PIN digit box widget.
class _PinBox extends StatelessWidget {
  const _PinBox({
    required this.controller,
    required this.focusNode,
    required this.theme,
    required this.hasError,
    required this.onChanged,
    required this.onKeyEvent,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final MueblyPinTheme theme;
  final bool hasError;
  final void Function(String) onChanged;
  final void Function(KeyEvent) onKeyEvent;

  @override
  Widget build(BuildContext context) {
    final borderColor = theme.borderColor ?? Colors.grey;
    final backgroundColor =
        theme.backgroundColor ?? Colors.grey;
    final textStyle =
        theme.textStyle ??
        context.b1.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: hasError ? Colors.red : Colors.black,
        );

    return SizedBox(
      height: theme.height,
      width: theme.width,
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: onKeyEvent,
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          onChanged: onChanged,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          style: textStyle,
          cursorColor: Colors.blue,
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: backgroundColor,
            contentPadding: EdgeInsets.zero,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.borderRadius),
              borderSide: BorderSide(
                color: borderColor,
                width: theme.borderWidth,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.borderRadius),
              borderSide: BorderSide(
                color: borderColor,
                width: theme.borderWidth,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.borderRadius),
              borderSide: BorderSide(
                color: borderColor,
                width: theme.borderWidth,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.borderRadius),
              borderSide: BorderSide(
                color: Colors.red,
                width: theme.borderWidth,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
