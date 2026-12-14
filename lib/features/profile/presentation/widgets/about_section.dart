// Package imports:
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/constants/app_links.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_toast.dart';
import 'package:hirebound/features/profile/presentation/widgets/profile_sections.dart';

/// End of the Profile tab: privacy policy, data deletion, support contact
/// and the installed app version.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static Future<void> _open(Uri uri) async {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened) AppToast.error(Strings.aboutOpenError.i18n);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileSectionTitle(Strings.aboutTitle.i18n),
        _LinkTile(
          icon: Icons.privacy_tip_outlined,
          label: Strings.aboutPrivacy.i18n,
          onTap: () => _open(Uri.parse(AppLinks.privacyPolicy)),
        ),
        SizedBox(height: 8.dsp),
        _LinkTile(
          icon: Icons.manage_accounts_outlined,
          label: Strings.aboutDeleteData.i18n,
          onTap: () => _open(Uri.parse(AppLinks.deleteAccount)),
        ),
        SizedBox(height: 8.dsp),
        _LinkTile(
          icon: Icons.mail_outline,
          label: Strings.aboutSupport.i18n,
          detail: AppLinks.supportEmail,
          onTap: () =>
              _open(Uri(scheme: 'mailto', path: AppLinks.supportEmail)),
        ),
        SizedBox(height: 20.dsp),
        const _VersionText(),
      ],
    );
  }
}

class _LinkTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? detail;
  final VoidCallback onTap;

  const _LinkTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.dsp);
    return Material(
      color: AppPalette.surfaceLow,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppPalette.surfaceHigh),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.dsp, vertical: 14.dsp),
          child: Row(
            children: [
              Icon(icon, size: 20.dsp, color: AppPalette.primary),
              SizedBox(width: 12.dsp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: AppText.sans(
                        15,
                        height: 22,
                        weight: FontWeight.w600,
                      ),
                    ),
                    if (detail != null)
                      Text(
                        detail!,
                        style: AppText.sans(
                          12,
                          height: 16,
                          color: AppPalette.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new,
                size: 18.dsp,
                color: AppPalette.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Hirebound · v1.0.0 (2)", read from the installed package.
class _VersionText extends StatelessWidget {
  const _VersionText();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final info = snapshot.data;
        if (info == null) return SizedBox(height: 16.dsp);
        return Text(
          Strings.aboutVersion.i18n.fill([info.version, info.buildNumber]),
          textAlign: TextAlign.center,
          style: AppText.mono(11, height: 16),
        );
      },
    );
  }
}
