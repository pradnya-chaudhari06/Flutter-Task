import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/presentation/widgets/contact_avatar.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:contacts_manager/presentation/widgets/sync_status_badge.dart';
import 'package:flutter/material.dart';

/// Displays a single contact summary row inside a raised Soft Neumorphic
/// surface backed by local SQLite data.
class ContactListTile extends StatelessWidget {
  const ContactListTile({required this.contact, this.onTap, super.key});

  final Contact contact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    final email = contact.email.trim().isNotEmpty
        ? contact.email.trim()
        : 'No email';
    final phone = contact.phone.trim().isNotEmpty
        ? contact.phone.trim()
        : 'No phone';

    return NeumorphicSurface(
      style: NeumorphicStyle.raised,
      borderRadius: AppSpacing.radiusMd,
      minHeight: AppSpacing.minTouchTarget,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ContactAvatar(contact: contact, size: 48),
          const SizedBox(width: AppSpacing.md + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  contact.fullName,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs + 1),
                _ContactMetaLine(icon: Icons.email_outlined, text: email),
                const SizedBox(height: 3),
                _ContactMetaLine(icon: Icons.phone_outlined, text: phone),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SyncStatusBadge(
                    status: contact.syncStatus,
                    compact: true,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: AppSpacing.sm),
            NeumorphicIconWell(
              icon: Icons.chevron_right,
              size: 32,
              iconSize: 18,
              iconColor: colors.textSecondary,
              backgroundColor: colors.surfaceSecondary,
              circular: true,
            ),
          ],
        ],
      ),
    );
  }
}

class _ContactMetaLine extends StatelessWidget {
  const _ContactMetaLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    return Row(
      children: [
        Icon(icon, size: 14, color: colors.textMuted),
        const SizedBox(width: AppSpacing.xs + 2),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
