import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/utils/functions.dart';
import 'package:nimbus/values/values.dart';

/// "Hire Me" dialog. Visitors can email (mail app or Gmail), copy the
/// address, message on WhatsApp or LinkedIn, or download the CV. Nothing
/// here needs a sign-in.
Future<void> showContactDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierColor: AppColors.ink.withValues(alpha: 0.5),
    builder: (_) => const ContactDialog(),
  );
}

class ContactDialog extends StatefulWidget {
  const ContactDialog({super.key});

  @override
  State<ContactDialog> createState() => _ContactDialogState();
}

class _ContactDialogState extends State<ContactDialog> {
  bool _copied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: StringConst.DEV_EMAIL));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: mobile ? 16 : 40,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(mobile ? 22 : 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Let's work together",
                      style: AppText.h3(size: mobile ? 22 : 24),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: AppColors.muted),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Pick whichever is easiest for you.',
                style: AppText.body(),
              ),
              const SizedBox(height: 22),
              _ContactOption(
                icon: Icons.mail_outline_rounded,
                iconColor: AppColors.brand,
                title: 'Email',
                subtitle: _copied ? 'Copied to clipboard' : StringConst.DEV_EMAIL,
                subtitleColor: _copied ? AppColors.success : null,
                onTap: () => openUrlLink(mailtoLink()),
                trailing: IconButton(
                  tooltip: 'Copy email address',
                  onPressed: _copyEmail,
                  icon: Icon(
                    _copied ? Icons.check_rounded : Icons.copy_rounded,
                    size: 20,
                    color: _copied ? AppColors.success : AppColors.muted,
                  ),
                ),
              ),
              _ContactOption(
                icon: Icons.open_in_new_rounded,
                iconColor: AppColors.brand,
                title: 'Write in Gmail',
                subtitle: 'Opens Gmail in your browser',
                onTap: () => openUrlLink(gmailComposeLink()),
              ),
              _ContactOption(
                icon: AppIcons.whatsapp,
                iconColor: AppColors.whatsapp,
                title: 'WhatsApp',
                subtitle: StringConst.PHONE_NUMBER,
                onTap: () => openUrlLink(whatsAppLink()),
              ),
              _ContactOption(
                icon: AppIcons.linkedin,
                iconColor: AppColors.linkedin,
                title: 'LinkedIn',
                subtitle: 'Connect or send me a message',
                onTap: () => openUrlLink(StringConst.LINKED_IN_URL),
              ),
              const SizedBox(height: 18),
              AppButton(
                label: 'Download my CV',
                icon: Icons.download_rounded,
                kind: ButtonKind.secondary,
                expand: true,
                onPressed: () => openUrlLink(StringConst.DOWNLOAD_CV_URL),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactOption extends StatefulWidget {
  const _ContactOption({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.subtitleColor,
    this.trailing,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color? subtitleColor;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  State<_ContactOption> createState() => _ContactOptionState();
}

class _ContactOptionState extends State<_ContactOption> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _hover = value),
          borderRadius: BorderRadius.circular(16),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
            decoration: BoxDecoration(
              color: _hover ? AppColors.brandSoft : AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _hover
                    ? AppColors.brand.withValues(alpha: 0.3)
                    : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(widget.icon, size: 19, color: widget.iconColor),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.title, style: AppText.label()),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.small(
                          color: widget.subtitleColor ?? AppColors.muted,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                widget.trailing ??
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: AppColors.muted,
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
