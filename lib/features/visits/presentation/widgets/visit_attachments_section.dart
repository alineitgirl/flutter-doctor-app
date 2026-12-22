import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/visit_attachment.dart';

/// Вложения в форме визита: уже сохранённые, новые (загрузятся при
/// сохранении) и пунктирная кнопка «Прикрепить» как на макете 10.
class VisitAttachmentsSection extends StatelessWidget {
  const VisitAttachmentsSection({
    super.key,
    required this.stored,
    required this.pending,
    required this.onAdd,
    required this.onOpenStored,
    required this.onOpenPending,
    required this.onRemoveStored,
    required this.onRemovePending,
  });

  final List<VisitAttachment> stored;
  final List<AttachmentUpload> pending;
  final VoidCallback? onAdd;
  final ValueChanged<VisitAttachment> onOpenStored;
  final ValueChanged<AttachmentUpload> onOpenPending;
  final ValueChanged<VisitAttachment>? onRemoveStored;
  final ValueChanged<AttachmentUpload>? onRemovePending;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        for (final a in stored)
          _AttachmentTile(
            fileName: a.fileName,
            onOpen: () => onOpenStored(a),
            onRemove: onRemoveStored == null ? null : () => onRemoveStored!(a),
          ),
        for (final f in pending)
          _AttachmentTile(
            fileName: f.fileName,
            subtitle: l10n.attachPending(_formatSize(context, f.bytes.length)),
            onOpen: () => onOpenPending(f),
            onRemove: onRemovePending == null
                ? null
                : () => onRemovePending!(f),
          ),
        _AttachButton(label: l10n.visitAttach, onPressed: onAdd),
      ],
    );
  }

  static String _formatSize(BuildContext context, int bytes) {
    final l10n = AppLocalizations.of(context);
    if (bytes < 1024 * 1024) {
      return l10n.attachSizeKb((bytes / 1024).ceil());
    }
    final mb = (bytes / (1024 * 1024)).toStringAsFixed(1);
    final locale = Localizations.localeOf(context).languageCode;
    return l10n.attachSizeMb(locale == 'en' ? mb : mb.replaceAll('.', ','));
  }
}

class _AttachmentTile extends StatelessWidget {
  const _AttachmentTile({
    required this.fileName,
    required this.onOpen,
    required this.onRemove,
    this.subtitle,
  });

  final String fileName;
  final String? subtitle;
  final VoidCallback onOpen;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final isPdf = attachmentKind(fileName) == AttachmentKind.pdf;

    return GlassCard(
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onOpen,
              borderRadius: BorderRadius.circular(tokens.cardRadius),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
                child: Row(
                  spacing: 12,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.linkSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isPdf
                            ? Icons.picture_as_pdf_outlined
                            : Icons.image_outlined,
                        color: AppColors.link,
                        size: 22,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 2,
                        children: [
                          Text(
                            fileName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle!,
                              style: TextStyle(
                                fontSize: 12,
                                color: tokens.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.attachRemove(fileName),
            icon: const Icon(Icons.close_rounded),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

class _AttachButton extends StatelessWidget {
  const _AttachButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    const radius = 22.0;

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      excludeSemantics: true,
      child: CustomPaint(
        foregroundPainter: const _DashedBorderPainter(
          color: AppColors.attachBorder,
          radius: radius,
        ),
        child: Material(
          color: AppColors.linkSoft.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(radius),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(radius),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 76),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    const Icon(
                      Icons.attach_file_rounded,
                      color: AppColors.link,
                    ),
                    Flexible(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.link,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 2.0, dash = 7.0, gap = 5.0;
    final rrect = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(stroke / 2),
      Radius.circular(radius),
    );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    for (final PathMetric metric
        in (Path()..addRRect(rrect)).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += dash + gap) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}
