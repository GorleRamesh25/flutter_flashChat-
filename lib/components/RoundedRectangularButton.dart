import 'package:flutter/material.dart';
import 'package:flash_chat_flutter/screens/registration_screen.dart';

class RoundedButtonWidget extends StatelessWidget {
  const RoundedButtonWidget({
    super.key,
    required this.color,
    required this.text,
    required this.onPressed,
  });

  final Color color;
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Material(
        elevation: 5.0,
        color: color,
        borderRadius: BorderRadius.circular(30.0),
        child: MaterialButton(
          minWidth: 200,
          height: 42,
          onPressed: onPressed,
          child: Text(text, style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
