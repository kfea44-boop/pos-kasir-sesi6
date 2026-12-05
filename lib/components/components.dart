import 'package:flutter/material.dart';
import 'package:flutter_application_1/colors.dart';

// Teks reusable, dipakai seperti:
//   RegularText('Rp 12.000')
//   RegularText.semiBold('3 Item', color: AppColors.white)
class RegularText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final Color? color;
  final double fontSize;
  final int maxLines;

  const RegularText(
    this.text, {
    super.key,
    this.color,
    this.fontSize = 14,
    this.maxLines = 1,
  }) : fontWeight = FontWeight.w400;

  const RegularText.medium(
    this.text, {
    super.key,
    this.color,
    this.fontSize = 14,
    this.maxLines = 1,
  }) : fontWeight = FontWeight.w500;

  const RegularText.semiBold(
    this.text, {
    super.key,
    this.color,
    this.fontSize = 14,
    this.maxLines = 1,
  }) : fontWeight = FontWeight.w600;

  const RegularText.bold(
    this.text, {
    super.key,
    this.color,
    this.fontSize = 14,
    this.maxLines = 1,
  }) : fontWeight = FontWeight.w700;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontWeight: fontWeight,
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

// Judul besar (halaman login / register)
class HeadingText extends StatelessWidget {
  final String text;
  final Color? color;

  const HeadingText(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: color,
      ),
    );
  }
}

InputDecoration _inputDecoration(String hint, Widget? prefix, Widget? suffix) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color),
      );

  return InputDecoration(
    hintText: hint,
    prefixIcon: prefix,
    suffixIcon: suffix,
    border: border(AppColors.secondary),
    enabledBorder: border(AppColors.secondary),
    focusedBorder: border(AppColors.primary),
  );
}

// Input reusable: wajib controller, ada hint, prefix, validator, keyboardType
class RegularFormInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Widget? prefix;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const RegularFormInput({
    super.key,
    required this.controller,
    this.hint = '',
    this.prefix,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      decoration: _inputDecoration(hint, prefix, null),
    );
  }
}

// Input password dengan tombol lihat/sembunyikan
class PasswordFormInput extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final String? Function(String?)? validator;

  const PasswordFormInput({
    super.key,
    required this.controller,
    this.hint = 'Password',
    this.validator,
  });

  @override
  State<PasswordFormInput> createState() => _PasswordFormInputState();
}

class _PasswordFormInputState extends State<PasswordFormInput> {
  bool hidden = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: hidden,
      decoration: _inputDecoration(
        widget.hint,
        null,
        IconButton(
          onPressed: () => setState(() => hidden = !hidden),
          icon: Icon(hidden ? Icons.visibility_off : Icons.visibility),
        ),
      ),
    );
  }
}