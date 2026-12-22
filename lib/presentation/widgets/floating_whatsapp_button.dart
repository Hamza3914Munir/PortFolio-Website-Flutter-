import 'package:flutter/material.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// Round WhatsApp button that opens a chat with a ready-made message.
/// Works on phones (WhatsApp app) and desktops (WhatsApp Web).
class FloatingWhatsAppButton extends StatefulWidget {
  const FloatingWhatsAppButton({super.key});

  @override
  State<FloatingWhatsAppButton> createState() => _FloatingWhatsAppButtonState();
}

class _FloatingWhatsAppButtonState extends State<FloatingWhatsAppButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Chat on WhatsApp',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Semantics(
          button: true,
          label: 'Chat on WhatsApp',
          child: GestureDetector(
            onTap: () => openUrlLink(whatsAppLink()),
            child: AnimatedScale(
              scale: _hover ? 1.08 : 1,
              duration: const Duration(milliseconds: 160),
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.whatsapp,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.whatsapp.withValues(alpha: 0.4),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  AppIcons.whatsapp,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
