import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:muebly/exports.dart';
import 'package:muebly/l10n/localization_service.dart';

enum MueblyTextFieldType {
  email,
  password,
  description,
  number,
  text,
  confirmPassword,
  datePicker,
  timePicker,
  documentPicker,
}

enum DateSelectionMode {
  past, // Can't pick dates after now
  future, // Can't pick dates before now
}

class MueblyTextField extends StatefulWidget {
  const MueblyTextField({
    required this.controller,
    this.padding = EdgeInsetsDirectional.zero,
    this.labelText,
    this.hintText,
    this.hintColor,
    this.type = MueblyTextFieldType.text,
    this.validator,
    this.prefixPath,
    this.suffixPath,
    this.contentPadding,
    this.readOnly,
    this.descriptionMaxCharacter = 200,
    this.regularMaxCharacter = 100,
    this.onTap,
    this.onChanged,
    this.borderRadius,
    this.passwordToMatch,
    this.backgroundColor = Colors.grey,
    this.showSuffixIcon,
    this.datePickerMode = DateSelectionMode.past,
    this.focusNode,
    this.textInputAction,
    this.onSubmitted,
    this.onDocumentPicked,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.keyboardType,
    this.suffixWidget,
    super.key,
  });

  final TextEditingController controller;
  final EdgeInsetsGeometry padding;
  final String? labelText;
  final String? hintText;
  final Color? hintColor;
  final MueblyTextFieldType type;
  final String? Function(String?)? validator;
  final String? prefixPath;
  final String? suffixPath;
  final EdgeInsetsGeometry? contentPadding;
  final bool? readOnly;
  final VoidCallback? onTap;
  final int regularMaxCharacter;
  final int descriptionMaxCharacter;
  final void Function(String)? onChanged;
  final double? borderRadius;
  final String? passwordToMatch;
  final Color? backgroundColor;
  final bool? showSuffixIcon;
  final DateSelectionMode datePickerMode;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final void Function(String)? onSubmitted;
  final void Function(PlatformFile?)? onDocumentPicked;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final Widget? suffixWidget;

  @override
  State<MueblyTextField> createState() => _MueblyTextFieldState();
}

class _MueblyTextFieldState extends State<MueblyTextField> {
  late final FocusNode _focusNode;
  bool _obscureText = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    // Only dispose the focus node if we created it internally
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  String? _validate(String? value) {
    final customError = widget.validator?.call(value);
    final typeError = customError;

    setState(() {
      _errorText = typeError;
    });

    return typeError;
  }

  Future<void> _handleDatePicker() async {
    final now = DateTime.now();
    final firstDate = widget.datePickerMode == DateSelectionMode.past
        ? DateTime(1900)
        : now;
    // For past dates (like DOB), calculate 21 years ago from today
    // This ensures users must be at least 21 years old
    final minimumAgeDate = DateTime(now.year - 21, now.month, now.day);
    final lastDate = widget.datePickerMode == DateSelectionMode.past
        ? minimumAgeDate
        : DateTime(2100);

    var initialDate = now;
    if (widget.controller.text.isNotEmpty) {
      try {
        initialDate = DateFormat('yyyy-MM-dd').parse(widget.controller.text);
      } catch (e) {
        initialDate = widget.datePickerMode == DateSelectionMode.past
            ? minimumAgeDate
            : DateTime.now();
      }
    } else {
      initialDate = widget.datePickerMode == DateSelectionMode.past
          ? minimumAgeDate
          : DateTime.now();
    }

    // Ensure initial date is within bounds
    if (initialDate.isBefore(firstDate)) {
      initialDate = firstDate;
      widget.controller.text = DateFormat('yyyy-MM-dd').format(initialDate);
      widget.onChanged?.call(widget.controller.text);
    } else if (initialDate.isAfter(lastDate)) {
      initialDate = lastDate;
      widget.controller.text = DateFormat('yyyy-MM-dd').format(initialDate);
      widget.onChanged?.call(widget.controller.text);
    }

    DateTime? selectedDate = initialDate;

    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          color: Colors.white,
          child: Column(
            children: [
              Container(
                height: 50,
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      child: Text(
                        Localization.cancel,
                        style: context.b2.copyWith(
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () => context.pop(),
                    ),
                    CupertinoButton(
                      child: Text(
                        Localization.done,
                        style: context.b2.copyWith(
                              color: Colors.blue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () {
                        if (selectedDate != null) {
                          final formattedDate = DateFormat(
                            'yyyy-MM-dd',
                          ).format(selectedDate!);
                          widget.controller.text = formattedDate;
                          widget.onChanged?.call(formattedDate);
                        }
                        context.pop();
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: initialDate,
                  minimumDate: firstDate,
                  maximumDate: lastDate,
                  onDateTimeChanged: (DateTime date) {
                    selectedDate = date;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleTimePicker() async {
    var initialTime = DateTime.now();

    // Try to parse existing time from controller
    if (widget.controller.text.isNotEmpty) {
      try {
        final timeFormat = DateFormat('hh:mm a');
        final parsedTime = timeFormat.parse(widget.controller.text);
        final now = DateTime.now();
        initialTime = DateTime(
          now.year,
          now.month,
          now.day,
          parsedTime.hour,
          parsedTime.minute,
        );
      } catch (e) {
        // If parsing fails, use current time
        initialTime = DateTime.now();
      }
    }

    await showCupertinoModalPopup<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.3),
      builder: (BuildContext context) {
        var tempPickedTime = initialTime;

        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(44)),
          ),
          height: 300,
          child: Column(
            children: [
              // Header with cancel and done buttons
              Container(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        Localization.cancel,
                        style: context.b2.copyWith(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    CupertinoButton(
                      onPressed: () {
                        final formattedTime = DateFormat(
                          'hh:mm a',
                        ).format(tempPickedTime);
                        widget.controller.text = formattedTime;
                        widget.onChanged?.call(formattedTime);
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        Localization.done,
                        style: context.b2.copyWith(
                          color: Colors.blue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Time picker
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: initialTime,
                  onDateTimeChanged: (DateTime newTime) {
                    tempPickedTime = newTime;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleDocumentPicker() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      widget.controller.text = file.name;
      // Notify any listeners about the programmatic text change
      widget.onChanged?.call(widget.controller.text);
      // Re-run validation to clear any previous error state now that a file is selected
      _validate(widget.controller.text);
      widget.onDocumentPicked?.call(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPassword =
        widget.type == MueblyTextFieldType.password ||
        widget.type == MueblyTextFieldType.confirmPassword;
    final isDescription = widget.type == MueblyTextFieldType.description;
    final isNumber = widget.type == MueblyTextFieldType.number;
    final isDatePicker = widget.type == MueblyTextFieldType.datePicker;
    final isTimePicker = widget.type == MueblyTextFieldType.timePicker;
    final isDocumentPicker = widget.type == MueblyTextFieldType.documentPicker;

    final borderColor = _errorText != null
        ? Colors.red
        : _focusNode.hasFocus
        ? Colors.blue
        : Colors.transparent;

    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        isDescription ? 24 : widget.borderRadius ?? 44,
      ),
      borderSide: BorderSide(
        color: borderColor,
      ),
    );

    final iconColor = _errorText != null
        ? Colors.red
        : Colors.grey;

    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.labelText != null) ...[
            Text(
              widget.labelText!,
              style: context.t1.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
          ],
          GestureDetector(
            onTap: isDatePicker
                ? _handleDatePicker
                : isTimePicker
                ? _handleTimePicker
                : isDocumentPicker
                ? _handleDocumentPicker
                : null,
            child: AbsorbPointer(
              absorbing: isDatePicker || isTimePicker || isDocumentPicker,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    isDescription ? 24 : widget.borderRadius ?? 44,
                  ),
                ),
                child: TextFormField(
                  cursorColor: Colors.blue,
                  focusNode: _focusNode,
                  controller: widget.controller,
                  obscureText: isPassword && _obscureText,
                  readOnly:
                      widget.readOnly ??
                      isDatePicker || isTimePicker || isDocumentPicker,
                  keyboardType:
                      widget.keyboardType ??
                      (widget.type == MueblyTextFieldType.email
                          ? TextInputType.emailAddress
                          : isPassword
                          ? TextInputType.visiblePassword
                          : isNumber
                          ? TextInputType.number
                          : isDocumentPicker
                          ? TextInputType.none
                          : TextInputType.text),
                  maxLines: isDescription ? 5 : 1,
                  maxLength: isDescription
                      ? widget.descriptionMaxCharacter
                      : widget.regularMaxCharacter,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  textCapitalization: widget.textCapitalization,
                  inputFormatters:
                      widget.inputFormatters ??
                      (isNumber
                          ? [FilteringTextInputFormatter.digitsOnly]
                          : null),
                  textInputAction: widget.textInputAction,
                  onFieldSubmitted: widget.onSubmitted,
                  onChanged: widget.onChanged,
                  onTap: widget.onTap,
                  validator: _validate,
                  style: _errorText != null
                      ? context.b2.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        )
                      : context.b2.copyWith(
                          color: Colors.grey,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor:
                        widget.backgroundColor ?? Colors.grey,
                    counterText: '',
                    hintText: widget.hintText,
                    hintStyle: context.b2.copyWith(
                      color: Colors.grey,
                    ),
                    errorStyle: const TextStyle(fontSize: 0, height: 0),
                    border: baseBorder,
                    enabledBorder: baseBorder,
                    focusedBorder: baseBorder,
                    errorBorder: baseBorder,
                    focusedErrorBorder: baseBorder,
                    prefixIconConstraints: const BoxConstraints(minWidth: 40),
                    suffixIconConstraints: const BoxConstraints(minWidth: 40),
                    prefixIcon: widget.prefixPath != null
                        ? Padding(
                            padding: const EdgeInsetsDirectional.only(
                              start: 12,
                            ),
                            child: SvgPicture.asset(
                              widget.prefixPath!,
                            ),
                          )
                        : null,
                    suffixIcon:
                        widget.suffixWidget ??
                        (widget.showSuffixIcon == false
                            ? null
                            : widget.showSuffixIcon == null
                            ? (isDatePicker
                                  ? Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: 12,
                                      ),
                                      child: SvgPicture.asset(
                                        AssetPaths.calendarIcon,
                                        colorFilter: ColorFilter.mode(
                                          iconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    )
                                  : isTimePicker
                                  ? Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: 12,
                                      ),
                                      child: Icon(
                                        Icons.access_time,
                                        color: iconColor,
                                        size: 20,
                                      ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: 16,
                                      ),
                                      child: buildSuffixIcon(
                                        iconColor,
                                        isPassword: isPassword,
                                      ),
                                    ))
                            : (isDatePicker
                                  ? Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: 12,
                                      ),
                                      child: SvgPicture.asset(
                                        AssetPaths.calendarIcon,
                                        colorFilter: ColorFilter.mode(
                                          iconColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    )
                                  : isTimePicker
                                  ? Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: 12,
                                      ),
                                      child: Icon(
                                        Icons.access_time,
                                        color: iconColor,
                                        size: 20,
                                      ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: buildSuffixIcon(
                                        iconColor,
                                        isPassword: isPassword,
                                      ),
                                    ))),
                    contentPadding: isDescription
                        ? const EdgeInsetsDirectional.only(
                            start: 16,
                            top: 48,
                          )
                        : widget.contentPadding ??
                              const EdgeInsetsDirectional.symmetric(
                                horizontal: 20,
                                vertical: 20,
                              ),
                  ),
                ),
              ),
            ),
          ),
          if (_errorText != null) ...[
            const SizedBox(height: 6),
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
      ),
    );
  }

  Widget? buildSuffixIcon(Color iconColor, {required bool isPassword}) {
    if (widget.suffixPath != null) {
      if (widget.suffixPath!.contains('svg')) {
        return SvgPicture.asset(
          widget.suffixPath!,
        );
      } else {
        return Image.asset(
          widget.suffixPath!,
        );
      }
    } else if (isPassword) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        child: SvgPicture.asset(
          width: 16,
          height: 16,
          _obscureText ? AssetPaths.eyeSlashIcon : AssetPaths.eyeIcon,
          colorFilter: ColorFilter.mode(
            iconColor,
            BlendMode.srcIn,
          ),
        ),
      );
    }
    return null;
  }
}
