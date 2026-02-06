import 'package:flutter/material.dart';

import '../../theme/ds_theme.dart';
import '../../theme/ds_theme_context.dart';
import '../../tokens/ds_radius.dart';
import '../../tokens/ds_spacing.dart';
import '../../tokens/ds_typography.dart';

class DSTextField extends FormField<String> {
  DSTextField({
    required this.label,
    super.key,
    this.helperText,
    this.hintText,
    this.controller,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.isEnabled = true,
    this.errorText,
    super.validator,
    super.onSaved,
    String? initialValue,
  }) : super(
          initialValue: controller != null ? controller.text : (initialValue ?? ''),
          builder: (FormFieldState<String> state) {
            final _DSTextFieldState fieldState = state as _DSTextFieldState;
            return fieldState._build(state.context);
          },
        );

  final String label;

  final String? helperText;

  final String? hintText;

  final TextEditingController? controller;

  final bool isObscure;

  final TextInputType keyboardType;

  final ValueChanged<String>? onChanged;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  final bool isEnabled;

  final String? errorText;

  @override
  FormFieldState<String> createState() => _DSTextFieldState();
}

class _DSTextFieldState extends FormFieldState<String> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  late bool _obscureText;
  late TextEditingController _effectiveController;

  @override
  DSTextField get widget => super.widget as DSTextField;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
    _obscureText = widget.isObscure;
    _effectiveController = widget.controller ?? TextEditingController(text: widget.initialValue);
    _effectiveController.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _effectiveController.removeListener(_onControllerChanged);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _onControllerChanged() {
    if (_effectiveController.text != value) {
      didChange(_effectiveController.text);
    }
  }

  @override
  void didChange(String? value) {
    super.didChange(value);
    if (_effectiveController.text != value) {
      _effectiveController.text = value ?? '';
    }
  }

  Widget _build(BuildContext context) {
    final dsTheme = context.dsTheme;
    final bool hasErrorState = hasError || widget.errorText != null;
    final String? effectiveErrorText = widget.errorText ?? errorText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isFocused ? dsTheme.background : dsTheme.surface,
            borderRadius: BorderRadius.circular(DSRadius.large),
            border: Border.all(
              color: hasErrorState
                  ? dsTheme.error
                  : (_isFocused ? dsTheme.primary : Colors.transparent),
              width: 2,
            ),
            boxShadow: _isFocused
                ? [
                    BoxShadow(
                      color: dsTheme.primary.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ]
                : [],
          ),
          child: Semantics(
            label: widget.label,
            hint: widget.hintText,
            textField: true,
            container: true,
            child: TextField(
              controller: _effectiveController,
              focusNode: _focusNode,
              obscureText: _obscureText,
              keyboardType: widget.keyboardType,
              onChanged: (val) {
                didChange(val);
                if (widget.onChanged != null) widget.onChanged!(val);
              },
              enabled: widget.isEnabled,
              style: DSTypography.body1.copyWith(
                color: widget.isEnabled
                    ? dsTheme.onBackground
                    : dsTheme.onSurface.withValues(alpha: 0.38),
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                labelText: widget.label,
                labelStyle: DSTypography.body2.copyWith(
                  color: _getLabelColor(dsTheme, hasErrorState),
                  fontWeight: _isFocused ? FontWeight.bold : FontWeight.normal,
                ),
                hintText: widget.hintText,
                hintStyle: DSTypography.body1.copyWith(
                  color: dsTheme.onSurface.withValues(alpha: 0.4),
                ),
                prefixIcon: widget.prefixIcon,
                suffixIcon: widget.isObscure
                    ? IconButton(
                        icon: Icon(
                          _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: dsTheme.onSurface.withValues(alpha: 0.6),
                        ),
                        onPressed: () => setState(() => _obscureText = !_obscureText),
                      )
                    : widget.suffixIcon,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: DSSpacing.primary,
                  vertical: DSSpacing.primary,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),
        ),
        if (hasErrorState || widget.helperText != null) ...[
          Padding(
            padding: const EdgeInsets.only(
              left: DSSpacing.tertiary,
              top: DSSpacing.quaternary,
            ),
            child: Text(
              effectiveErrorText ?? widget.helperText!,
              style: DSTypography.caption.copyWith(
                color: hasErrorState ? dsTheme.error : dsTheme.onSurface.withValues(alpha: 0.6),
                fontWeight: hasErrorState ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Color _getLabelColor(DSTheme dsTheme, bool hasError) {
    if (hasError) return dsTheme.error;
    if (_isFocused) return dsTheme.primary;
    return dsTheme.onSurface.withValues(alpha: 0.6);
  }
}
