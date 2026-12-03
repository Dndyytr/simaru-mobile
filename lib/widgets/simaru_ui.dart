import 'package:flutter/material.dart';

class SimaruUI {
  static const bg = Color(0xFFF6F5F2);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE4E2DD);
  static const ink = Color(0xFF18181B);
  static const muted = Color(0xFF52525B);
  static const teal = Color(0xFF0F766E);
  static const green = Color(0xFF15803D);
  static const amber = Color(0xFFB45309);
  static const red = Color(0xFFB91C1C);

  static Widget header(String title, String subtitle) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: ink)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontSize: 13, color: muted)),
        ],
      );

  static Widget card({required Widget child, Color color = surface, Color borderColor = border}) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: child,
      );

  static Widget badge(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)),
        child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
      );

  static Widget stateBox(String message, {String? actionLabel, VoidCallback? onAction, bool isLoading = false, bool isError = false}) {
    final accent = isError ? red : teal;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isError ? red.withValues(alpha: 0.4) : border),
        ),
        child: Row(
          children: [
            if (isLoading)
              SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: accent))
            else
              Icon(isError ? Icons.error_outline : Icons.info_outline, size: 20, color: accent),
            const SizedBox(width: 10),
            Expanded(child: Text(message, style: const TextStyle(fontSize: 13, color: ink))),
            if (actionLabel != null && onAction != null)
              TextButton(onPressed: onAction, style: TextButton.styleFrom(foregroundColor: accent), child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
