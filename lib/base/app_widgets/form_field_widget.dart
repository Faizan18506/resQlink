import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
          import 'package:flutter/services.dart';

          import '../constants/app_colors.dart';

          class FormFieldWidget extends StatefulWidget {
            final String hint;
            final String? labelText;
            final TextEditingController controller;
            final String? prefixIcon;
            final String? countryCode;
            final Widget? suffixWidget;
            final Widget? prefixWidget;
            final Color prefixIconColor;
            final bool hasBorder;
            final List<TextInputFormatter>? inputFormatter;
            final bool readOnly;
            final String? suffixIcon;
            final TextInputType? inputType;
            final VoidCallback? onTap;
            final bool isPassword;
            final bool isPhone;
            final bool isDescription;
            final FormFieldValidator<String>? validator;
            const FormFieldWidget({
              Key? key,
              required this.hint,
              required this.controller,
              this.prefixIcon,
              this.inputFormatter,
              this.prefixIconColor = Colors.grey,
              this.suffixIcon,
              this.prefixWidget,
              this.suffixWidget,
              this.readOnly = false,
              this.onTap,
              this.hasBorder = true,
              this.isPassword = false,
              this.isPhone = false,
              this.isDescription = false,
              this.validator,
              this.inputType,
              this.countryCode,
              this.labelText,
            }) : super(key: key);
            @override
            State<FormFieldWidget> createState() => _FormFieldWidgetState();
          }

          class _FormFieldWidgetState extends State<FormFieldWidget> {
            late bool isObscureText;
            late String _selectedCountryCode;
            late FocusNode _focusNode;
            late Color _prefixIconColor;
            final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
            bool _hasError = false;

            @override
            void initState() {
              super.initState();
              isObscureText = widget.isPassword;
              _selectedCountryCode = widget.countryCode ?? '+1';
              _prefixIconColor = widget.prefixIconColor;
              _focusNode = FocusNode()..addListener(_updateIconColor);
              widget.controller.addListener(_onTextChanged);
            }

            void _onTextChanged() {
              if (_hasError) {
                if (widget.controller.text.isEmpty) {
                  setState(() {
                    _hasError = false;
                  });
                  _fieldKey.currentState?.reset();
                } else {
                  final result = widget.validator?.call(widget.controller.text);
                  setState(() {
                    _hasError = result != null;
                  });
                  if (result == null) {
                    _fieldKey.currentState?.reset();
                  }
                }
              }
            }

            void _updateIconColor() {
              setState(() {
                _prefixIconColor = _focusNode.hasFocus
                    ? (_hasError ? AppColors.errorColor : AppColors.lightRedColor)
                    : (_hasError ? AppColors.errorColor : AppColors.greyTextColor);
              });
            }

            @override
            void dispose() {
              _focusNode.removeListener(_updateIconColor);
              _focusNode.dispose();
              widget.controller.removeListener(_onTextChanged);
              super.dispose();
            }

            @override
            Widget build(BuildContext context) {
              final border = OutlineInputBorder(
                borderSide: widget.isDescription
                    ? BorderSide.none
                    : (widget.hasBorder
                        ? BorderSide(color: AppColors.greyTextColor, width: 1)
                        : BorderSide.none),
                borderRadius: BorderRadius.circular(20),
              );
              final focusedBorder = OutlineInputBorder(
                borderSide: widget.isDescription
                    ? BorderSide.none
                    : (widget.hasBorder
                        ? BorderSide(color: AppColors.sosColor, width: 1)
                        : BorderSide.none),
                borderRadius: BorderRadius.circular(24),
              );

              return TextFormField(
                key: _fieldKey,
                controller: widget.controller,
                focusNode: _focusNode,
                inputFormatters: widget.inputFormatter,
                obscureText: isObscureText,
                keyboardType: widget.inputType,
                onTap: widget.onTap,
                readOnly: widget.readOnly,
                maxLines: widget.isDescription ? 3 : 1,
                cursorColor: AppColors.lightRedColor,
                cursorHeight: 20,
                autovalidateMode: AutovalidateMode.disabled,
                validator: (value) {
                  final result = widget.validator?.call(value);
                  setState(() => _hasError = result != null);
                  return result;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: widget.isDescription ? AppColors.bodyColor : AppColors.whiteColor,
                  hintText: widget.hint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyTextColor,
                  ),
                  labelText: widget.labelText,
                  labelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyTextColor,
                  ),
                  contentPadding: widget.isDescription
                      ? EdgeInsets.symmetric(vertical: 15, horizontal: 20)
                      : EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  border: border,
                  focusedBorder: focusedBorder,
                  enabledBorder: _hasError
                      ? OutlineInputBorder(
                          borderSide: widget.isDescription
                              ? BorderSide.none
                              : BorderSide(color: AppColors.errorColor, width: 1),
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                        )
                      : focusedBorder,
                  errorBorder: OutlineInputBorder(
                    borderSide: widget.isDescription
                        ? BorderSide.none
                        : BorderSide(color: AppColors.errorColor, width: 1),
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: widget.isDescription
                        ? BorderSide.none
                        : BorderSide(color: AppColors.errorColor, width: 1),
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                  ),
                  errorStyle: const TextStyle(color: AppColors.errorColor),
                  suffixIcon: widget.suffixWidget ?? _buildSuffixIcon(),
                  prefixIcon: widget.prefixWidget ?? _buildPrefixIcon(),
                ),
              );
            }

            Widget? _buildPrefixIcon() {
              if (widget.isPhone) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CountryCodePicker(
                      onChanged: (code) =>
                          setState(() => _selectedCountryCode = code.dialCode ?? '+1'),
                      initialSelection: 'US',
                      showFlagMain: false,
                      showCountryOnly: false,
                      alignLeft: false,
                    ),
                    _buildVerticalDivider(),
                  ],
                );
              } else if (widget.prefixIcon != null) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: 20),
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Image.asset(widget.prefixIcon!, width: 20, height: 20),
                    ),
                    _buildVerticalDivider(),
                  ],
                );
              }
              return null;
            }

            Widget? _buildSuffixIcon() {
              if (widget.isPassword) {
                return Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => isObscureText = !isObscureText),
                    child: Icon(
                      isObscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: isObscureText ? AppColors.greyTextColor : AppColors.lightRedColor,
                    ),
                  ),
                );
              } else if (widget.suffixIcon != null) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset(widget.suffixIcon!, width: 20, height: 20),
                );
              }
              return null;
            }

            Widget _buildVerticalDivider() {
              return Container(
                height: 20,
                width: 1,
                color: AppColors.greyTextColor,
                margin: const EdgeInsets.symmetric(horizontal: 12),
              );
            }
          }