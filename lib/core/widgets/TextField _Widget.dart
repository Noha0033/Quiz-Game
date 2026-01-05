import 'package:flutter/material.dart';
import '../theme/AppColors.dart';

class AppTextField extends StatefulWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextEditingController controller;
  final double height;
  final double width;
  final bool isRequired;
  final TextInputType keyboardType;
  final Color? textColor;
  final Color? hintColor;

  const AppTextField({
    super.key,
    required this.hint,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.height = 50,
    this.width = double.infinity,
    this.isRequired = true,
    this.keyboardType = TextInputType.number,
    Color? textColor,
    Color? hintColor,
  }) : textColor = textColor, hintColor = hintColor;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;
  bool _obscureText = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void validate() {
    if (!widget.isRequired) return;
    if (widget.controller.text.trim().isEmpty) {
      setState(() => _errorText = 'هذا الحقل مطلوب');
    } else {
      setState(() => _errorText = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: widget.width,
          height: widget.height,
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            obscureText: widget.isPassword ? _obscureText : false,
            onChanged: (_) => validate(),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            // مهم لتثبيت الاتجاه
            style: const TextStyle(
              fontSize: 15,
              fontFamily: 'Tajawal',
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            decoration: InputDecoration(
              /// 🔹 كل الأيقونات في اليسار
              suffixIcon: Icon(
                widget.icon,
                color: _isFocused ? Colors.black : Colors.grey,
              ),

              /// 👁️ أيقونة الرؤية فقط في اليمين
              prefixIcon: widget.isPassword
                  ? IconButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: _isFocused ? Colors.black : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : null,

              hintText: widget.hint,
              hintStyle: const TextStyle(
                fontSize: 11,
                fontFamily: 'Tajawal',
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),

              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 14,
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade600, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.black, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
            ),
          ),
        ),

        if (_errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8),
            child: Text(
              _errorText!,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.red,
                fontFamily: 'Tajawal',
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
          ),
      ],
    );
  }
}
