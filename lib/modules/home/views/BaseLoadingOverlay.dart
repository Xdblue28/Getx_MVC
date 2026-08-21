import 'package:flutter/material.dart';

class BaseAbsorbPointer extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const BaseAbsorbPointer({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: isLoading,
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: isLoading ? 0.6 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: child,
          ),
          if (isLoading)
            const Positioned.fill(
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Color(0xFF1A3A5C),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
