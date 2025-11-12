import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType type;

  const CustomButton({
    Key? key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.type = ButtonType.primary,
  }) : super(key: key);

  Color _getColor() {
    switch (type) {
      case ButtonType.primary:
        return const Color(0xFF0066FF);
      case ButtonType.secondary:
        return const Color(0xFF4CAF50);
      case ButtonType.disabled:
        return const Color(0xFFBDBDBD);
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, color: Colors.white, size: 24);
    final labelWidget = Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );

    final children = iconPosition == IconPosition.left
        ? [iconWidget, const SizedBox(width: 8), labelWidget]
        : [labelWidget, const SizedBox(width: 8), iconWidget];

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: _getColor(),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      ),
    );
  }
}

// Demo App
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Custom buttons')),
        backgroundColor: const Color(0xFFF5F5F5),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Primary button with icon on left
                CustomButton(
                  label: 'Submit',
                  icon: Icons.check,
                  type: ButtonType.primary,
                  iconPosition: IconPosition.left,
                ),
                const SizedBox(height: 16),

                // Secondary button with icon on right
                CustomButton(
                  label: 'Time',
                  icon: Icons.access_time,
                  type: ButtonType.secondary,
                  iconPosition: IconPosition.right,
                ),
                const SizedBox(height: 16),

                // Disabled button
                CustomButton(
                  label: 'Account',
                  icon: Icons.account_circle,
                  type: ButtonType.disabled,
                  iconPosition: IconPosition.left,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
