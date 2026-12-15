import 'package:sukientotapp/core/utils/import/global.dart';
import 'package:sukientotapp/data/models/settings_model.dart';
import 'package:url_launcher/url_launcher.dart';

/// Contact options: chat and call the team, plus the social channels.
///
/// The links come from the settings fetched at launch. A channel without a
/// link is left out instead of showing a dead card.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  SettingsModel _readSettings() {
    final stored = StorageService.readMapData(key: LocalStorageKeys.settings);
    if (stored is Map) {
      return SettingsModel.fromJson(Map<String, dynamic>.from(stored));
    }
    return SettingsModel.empty();
  }

  @override
  Widget build(BuildContext context) {
    final settings = _readSettings();

    final channels = <_SocialChannel>[
      _SocialChannel(
        label: 'social_community'.tr,
        icon: FIcons.users,
        color: AppColors.primary,
        url: settings.facebookGroup,
      ),
      _SocialChannel(
        label: 'Facebook',
        icon: FIcons.thumbsUp,
        color: const Color(0xFF1877F2),
        url: settings.facebook,
      ),
      _SocialChannel(
        label: 'Zalo',
        icon: FIcons.messageCircle,
        color: const Color(0xFF0068FF),
        url: _zaloUrl(settings.zalo),
      ),
      _SocialChannel(
        label: 'TikTok',
        icon: FIcons.music,
        color: const Color(0xFF111827),
        url: settings.tiktok,
      ),
      _SocialChannel(
        label: 'YouTube',
        icon: FIcons.play,
        color: const Color(0xFFFF0000),
        url: settings.youtube,
      ),
      _SocialChannel(
        label: 'Instagram',
        icon: FIcons.camera,
        color: const Color(0xFFE1306C),
        url: settings.instagram,
      ),
    ].where((channel) => channel.url.isNotEmpty).toList();

    return FScaffold(
      childPad: false,
      header: Container(
        padding: EdgeInsets.only(
          top: context.statusBarHeight + 8,
          left: 16,
          right: 16,
          bottom: 8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Get.back<void>(),
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back,
                    color: AppColors.lightForeground,
                    size: 24,
                  ),
                ),
              ),
            ),
            Text(
              'support_center'.tr,
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _ContactButton(
                    icon: FIcons.messagesSquare,
                    label: 'support_chat'.tr,
                    onTap: () => _openLink(_zaloUrl(settings.zalo)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ContactButton(
                    icon: FIcons.phoneCall,
                    label: 'support_call'.tr,
                    onTap: () => _callHotline(settings.hotline),
                  ),
                ),
              ],
            ),
            if (channels.isNotEmpty) ...[
              const SizedBox(height: 28),
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'social_networks'.tr,
                    style: context.typography.lg.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.fTheme.colors.foreground,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              for (var i = 0; i < channels.length; i += 2) ...[
                if (i > 0) const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _SocialCard(channel: channels[i])),
                    const SizedBox(width: 12),
                    Expanded(
                      child: i + 1 < channels.length
                          ? _SocialCard(channel: channels[i + 1])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

/// The backend keeps either a full link or only the Zalo id/phone number.
String _zaloUrl(String zalo) {
  if (zalo.isEmpty) return '';
  if (zalo.startsWith('http')) return zalo;
  return 'https://zalo.me/$zalo';
}

Future<void> _openLink(String url) async {
  if (url.isEmpty) {
    AppSnackbar.showInfo(message: 'no_contact_info'.tr);
    return;
  }

  final uri = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
  final opened =
      uri != null && await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!opened) {
    AppSnackbar.showError(message: 'cannot_open_link'.tr);
  }
}

Future<void> _callHotline(String hotline) async {
  if (hotline.isEmpty) {
    AppSnackbar.showInfo(message: 'no_contact_info'.tr);
    return;
  }

  final uri = Uri(scheme: 'tel', path: hotline.replaceAll(RegExp(r'\s+'), ''));
  final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!opened) {
    AppSnackbar.showError(message: 'cannot_open_link'.tr);
  }
}

class _SocialChannel {
  final String label;
  final IconData icon;
  final Color color;
  final String url;

  const _SocialChannel({
    required this.label,
    required this.icon,
    required this.color,
    required this.url,
  });
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 112,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(height: 10),
            Text(
              label,
              style: context.typography.lg.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialCard extends StatelessWidget {
  final _SocialChannel channel;

  const _SocialCard({required this.channel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openLink(channel.url),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: channel.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(channel.icon, color: channel.color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                channel.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.typography.sm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.fTheme.colors.foreground,
                ),
              ),
            ),
            Icon(
              FIcons.chevronRight,
              size: 16,
              color: context.fTheme.colors.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }
}
