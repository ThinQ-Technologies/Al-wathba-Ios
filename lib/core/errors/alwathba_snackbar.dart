import 'package:flutter/material.dart';

class AppSnackbar {
  static void showSuccess(BuildContext context, String message) {
    _showTopToast(context, message, Colors.green, Icons.check_circle);
  }

  static void showError(BuildContext context, String message) {
    _showTopToast(context, message, Colors.red, Icons.error);
  }

  static void _showTopToast(
    BuildContext context,
    String message,
    Color color,
    IconData icon,
  ) {
    final overlay = Overlay.of(context);
    final topPadding = MediaQuery.of(context).padding.top;

    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: topPadding + 12,
        left: 12,
        right: 12,
        child: Material(
          color: Colors.transparent,
          child: _TopToastCard(
            message: message,
            color: color,
            icon: icon,
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 3), () {
      overlayEntry.remove();
    });
  }
}

class _TopToastCard extends StatelessWidget {
  final String message;
  final Color color;
  final IconData icon;

  const _TopToastCard({
    required this.message,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSlide(
      offset: const Offset(0, 0.5),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,
              spreadRadius: 1,
              color: Colors.black26,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
