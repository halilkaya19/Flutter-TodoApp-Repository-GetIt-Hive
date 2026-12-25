import 'package:flutter/material.dart';

class AppbarActionButton extends StatelessWidget {
  const AppbarActionButton({
    super.key,
    required this.onPress,
    required this.icons,
  });
  final VoidCallback onPress;
  final IconData icons;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPress, icon: Icon(icons));
  }
}
