import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_ui.dart';

class AppButton extends StatefulWidget {
  final String title;
  final Future<void> Function()? onPress;
  final Color color;

  const AppButton({
    super.key,
    required this.title,
    this.onPress,
    this.color = primaryColor, // default color if not provided
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isLoading = false;

  Future<void> _handlePress() async {
    if (widget.onPress != null && !_isLoading) {
      setState(() {
        _isLoading = true;
      });
      try {
        await widget.onPress!();
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPress == null ? null : _handlePress,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        padding: const EdgeInsets.symmetric(vertical: 15),
        backgroundColor: widget.color, // ✅ use passed color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
        ),
      ),
      child: _isLoading
          ? const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      )
          : Text(
        widget.title,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
