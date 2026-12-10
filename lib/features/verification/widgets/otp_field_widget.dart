import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class OtpFieldWidget extends StatefulWidget {
  const OtpFieldWidget({
    super.key,
    required this.length,
    required this.onChanged,
    this.hasError = false,
  });

  final int length;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  State<OtpFieldWidget> createState() => OtpFieldWidgetState();
}

class OtpFieldWidgetState extends State<OtpFieldWidget>
    with SingleTickerProviderStateMixin {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late AnimationController _cursorAnimController;
  late Animation<double> _cursorOpacity;
  String _lastText = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();

    _cursorAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _cursorOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _cursorAnimController, curve: Curves.easeInOut),
    );

    _focusNode.addListener(_onFocusChanged);
    _controller.addListener(_onControllerChanged);
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      _cursorAnimController.repeat(reverse: true);
    } else {
      _cursorAnimController.stop();
    }
    setState(() {});
  }

  void _onControllerChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _focusNode.dispose();
    _cursorAnimController.dispose();
    super.dispose();
  }

  void clear() {
    _lastText = '';
    _controller.clear();
    widget.onChanged('');
    if (_focusNode.canRequestFocus) {
      _focusNode.requestFocus();
    }
  }

  void _onCodeChanged(String value) {
    if (value != _lastText) {
      _lastText = value;
      widget.onChanged(value);
    }
  }

  void _onBoxTapped(int index) {
    if (!_focusNode.hasFocus) {
      _focusNode.requestFocus();
    }
    final text = _controller.text;
    if (index < text.length) {
      // Select the specific digit at this box:
      // - Pressing Backspace on keyboard deletes this exact digit
      // - Typing a number on keyboard replaces this exact digit
      _controller.value = _controller.value.copyWith(
        selection: TextSelection(
          baseOffset: index,
          extentOffset: index + 1,
        ),
      );
    } else {
      // Box is beyond current text: position cursor at the next available slot
      _controller.value = _controller.value.copyWith(
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text != null && text.isNotEmpty) {
      String digits = _convertArabicNumerals(text).replaceAll(RegExp(r'\D'), '');
      if (digits.isNotEmpty) {
        if (digits.length > widget.length) {
          digits = digits.substring(0, widget.length);
        }
        _controller.value = TextEditingValue(
          text: digits,
          selection: TextSelection.collapsed(offset: digits.length),
        );
        _onCodeChanged(digits);
      }
    }
  }

  static String _convertArabicNumerals(String input) {
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    for (int i = 0; i < arabic.length; i++) {
      input = input.replaceAll(arabic[i], english[i]);
    }
    return input;
  }

  @override
  Widget build(BuildContext context) {
    const double borderWidth = 0.7;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double maxWidth = constraints.maxWidth;
          final double horizontalMargin = maxWidth < 340 ? 2.5 : 3.5;
          final double totalMargin = widget.length * (horizontalMargin * 2);
          final double availableForBoxes = maxWidth - totalMargin;
          final double boxWidth =
              (availableForBoxes / widget.length).clamp(32.0, 50.0);
          final double boxHeight = (boxWidth * 1.2).clamp(52.0, 60.0);

          final text = _controller.text;
          final selection = _controller.selection;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (!_focusNode.hasFocus) {
                _focusNode.requestFocus();
              }
              _onBoxTapped(_controller.text.length);
            },
            onLongPress: _pasteFromClipboard,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 1. Transparent native TextField with IgnorePointer so it handles
                // keyboard input, backspace, and autofill without intercepting box taps
                Positioned.fill(
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: 0.0,
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        showCursor: false,
                        enableInteractiveSelection: false,
                        inputFormatters: [
                          _OtpInputFormatter(maxLength: widget.length),
                        ],
                        onChanged: _onCodeChanged,
                      ),
                    ),
                  ),
                ),

                // 2. High-performance interactive visual boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(widget.length, (index) {
                    final bool hasChar = index < text.length;
                    final String char = hasChar ? text[index] : '';

                    final bool isSelected = _focusNode.hasFocus &&
                        selection.isValid &&
                        !selection.isCollapsed &&
                        selection.start <= index &&
                        index < selection.end;

                    final bool isCursorHere = _focusNode.hasFocus &&
                        selection.isValid &&
                        selection.isCollapsed &&
                        (selection.baseOffset == index ||
                            (index == text.length &&
                                selection.baseOffset >= text.length));

                    Color boxBorderColor;
                    double boxBorderWidth = borderWidth;
                    Color boxBgColor = Theme.of(context).cardColor;

                    if (widget.hasError) {
                      boxBorderColor = Colors.orange;
                    } else if (isSelected) {
                      boxBorderColor = Theme.of(context).primaryColor;
                      boxBorderWidth = borderWidth * 2.0;
                      boxBgColor = Theme.of(context)
                          .primaryColor
                          .withValues(alpha: 0.08);
                    } else if (isCursorHere) {
                      boxBorderColor = Theme.of(context).primaryColor;
                      boxBorderWidth = borderWidth * 1.8;
                      boxBgColor = Colors.white;
                    } else {
                      boxBorderColor = Theme.of(context)
                          .disabledColor
                          .withValues(alpha: 0.6);
                    }

                    Widget childContent;
                    if (hasChar) {
                      childContent = Text(
                        char,
                        style: robotoBold.copyWith(
                          fontSize: boxWidth < 42
                              ? Dimensions.fontSizeLarge
                              : Dimensions.fontSizeExtraLarge,
                          color: isSelected
                              ? Theme.of(context).primaryColor
                              : Theme.of(context).textTheme.bodyLarge?.color,
                        ),
                      );
                    } else if (isCursorHere && _focusNode.hasFocus) {
                      childContent = FadeTransition(
                        opacity: _cursorOpacity,
                        child: Container(
                          width: 1.5,
                          height: boxHeight * 0.45,
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    } else {
                      childContent = const SizedBox();
                    }

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _onBoxTapped(index),
                      onLongPress: _pasteFromClipboard,
                      child: Container(
                        width: boxWidth,
                        height: boxHeight,
                        margin: EdgeInsets.symmetric(
                          horizontal: horizontalMargin,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: boxBgColor,
                          borderRadius: BorderRadius.circular(
                            Dimensions.radiusDefault,
                          ),
                          border: Border.all(
                            color: boxBorderColor,
                            width: boxBorderWidth,
                          ),
                        ),
                        child: childContent,
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OtpInputFormatter extends TextInputFormatter {
  final int maxLength;
  _OtpInputFormatter({required this.maxLength});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = newValue.text;

    // Convert Arabic numerals to Western digits
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    for (int i = 0; i < arabic.length; i++) {
      newText = newText.replaceAll(arabic[i], english[i]);
    }
    // Remove non-digits
    newText = newText.replaceAll(RegExp(r'\D'), '');

    // Case 1: Within maxLength
    if (newText.length <= maxLength) {
      int newOffset = newValue.selection.baseOffset.clamp(0, newText.length);
      return TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newOffset),
      );
    }

    // Case 2: User typed a character when already at maxLength
    // Replace the next character rather than overflowing
    if (oldValue.text.length == maxLength && newText.length == maxLength + 1) {
      int insertedIndex = newValue.selection.baseOffset - 1;
      if (insertedIndex >= 0 && insertedIndex < maxLength) {
        String replaced = newText.substring(0, insertedIndex + 1) +
            newText.substring(insertedIndex + 2);
        return TextEditingValue(
          text: replaced,
          selection: TextSelection.collapsed(offset: insertedIndex + 1),
        );
      }
    }

    // Case 3: Overflow/pasting - truncate to maxLength
    String truncated = newText.substring(0, maxLength);
    return TextEditingValue(
      text: truncated,
      selection: TextSelection.collapsed(offset: truncated.length),
    );
  }
}
