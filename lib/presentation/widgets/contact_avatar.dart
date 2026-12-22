import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:flutter/material.dart';

/// Circular contact avatar framed by a soft neumorphic ring, displaying a
/// validated HTTPS image when reachable and falling back seamlessly to
/// deterministic, high-contrast initials offline or on load error.
class ContactAvatar extends StatelessWidget {
  const ContactAvatar({required this.contact, this.size = 44, super.key});

  final Contact contact;
  final double size;

  /// Computes a stable palette index from [localId] using FNV-1a 32-bit hashing
  /// so the same contact keeps the same color across rebuilds and restarts.
  static int paletteIndexFor(String localId) {
    var hash = 0x811c9dc5;
    for (final unit in localId.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    return hash % NeumorphicColors.light.avatarPalette.length;
  }

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    final pair = colors.avatarPalette[paletteIndexFor(contact.localId)];
    final fontSize = size >= 64 ? 22.0 : 15.0;
    final initialsBadge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: pair.background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        contact.initials,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: pair.foreground,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
        ),
        maxLines: 1,
        overflow: TextOverflow.clip,
      ),
    );

    final url = contact.imageUrl?.trim();
    final inner = (url == null || url.isEmpty)
        ? initialsBadge
        : ClipOval(
            child: Image.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return initialsBadge;
              },
              errorBuilder: (context, error, stackTrace) => initialsBadge,
            ),
          );

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.surfacePrimary,
        shape: BoxShape.circle,
        border: Border.all(color: colors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: colors.highlightShadow,
            offset: const Offset(-2, -2),
            blurRadius: 5,
          ),
          BoxShadow(
            color: colors.softShadow,
            offset: const Offset(2, 3),
            blurRadius: 8,
          ),
        ],
      ),
      child: ClipOval(child: inner),
    );
  }
}
