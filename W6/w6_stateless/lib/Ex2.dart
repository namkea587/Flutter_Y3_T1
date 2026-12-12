import 'package:flutter/material.dart';

enum ButtonType {
  primary,
  secondary,
  disabled,
}

enum IconPosition {
  left,
  right,
}

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType type;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.type = ButtonType.primary,
  });

  Color get buttonColor {
    switch (type) {
      case ButtonType.primary:
        return Colors.blue;

      case ButtonType.secondary:
        return Colors.green;

      case ButtonType.disabled:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: type == ButtonType.disabled ? null : () {},

        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          elevation: 5,
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPosition == IconPosition.left) ...[
              Icon(icon),
              const SizedBox(width: 8),
            ],
           Text(label),
            if (iconPosition == IconPosition.right) ...[
              const SizedBox(width: 8),
              Icon(icon),
            ],
          ],
        ),
      ),
    );
  }
}

// Main function
void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ButtonPage(),
    ),
  );
}

// Main screen
class ButtonPage extends StatelessWidget {
  const ButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: const Text("Custom buttons"),
        backgroundColor: const Color(0xFFFFFFFF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SizedBox(height: 35),

            CustomButton(
              label: "Submit",
              icon: Icons.check,
              type: ButtonType.primary,
              iconPosition: IconPosition.left,
            ),
            SizedBox(height: 18),

            CustomButton(
              label: "Time",
              icon: Icons.access_time,
              type: ButtonType.secondary,
              iconPosition: IconPosition.right,
            ),

            SizedBox(height: 18),

            CustomButton(
              label: "Account",
              icon: Icons.account_tree,
              type: ButtonType.disabled,
              iconPosition: IconPosition.right,
            ),
          ],
        ),
      ),
    );
  }
}
