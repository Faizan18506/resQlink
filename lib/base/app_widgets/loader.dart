import 'dart:math';
import 'package:flutter/material.dart';

class CustomLoader extends StatefulWidget {
  final String? text;

  const CustomLoader({Key? key, this.text}) : super(key: key);

  @override
  State<CustomLoader> createState() => _CustomLoaderState();
}

class _CustomLoaderState extends State<CustomLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // Infinite rotation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.6),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.6),
              blurRadius: 20,
              spreadRadius: 3,
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RotationTransition(
              turns: _controller,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40), // Rounded logo
                child: Image.asset(
                  'assets/images/splash_img.png',
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (widget.text != null) ...[
              const SizedBox(height: 12),
              AnimatedOpacity(
                opacity: 1.0,
                duration: const Duration(seconds: 1),
                child: Text(
                  widget.text!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

// Show loader
void showCustomLoader(BuildContext context, {String? text}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => CustomLoader(text: text ?? "Loading..."),
  );
}

// Hide loader
void hideCustomLoader(BuildContext context) {
  Navigator.of(context, rootNavigator: true).pop();
}
