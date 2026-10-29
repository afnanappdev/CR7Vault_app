import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  // Same palette as the Home screen
  static const Color _accent = Color(0xFFF2B01E);
  static const Color _bg = Color(0xFF212121);

  static const String _contactEmail = 'iamafnanktk@gmail.com';
  static const String _lastUpdated = 'October 29, 2026';

  static const List<_PolicySection> _sections = [
    _PolicySection(
      title: 'Overview',
      body:
          'CR7Vault is an unofficial wallpaper and personalization app designed for football fans '
          'to browse, save, and apply wallpapers to their device backgrounds. This Privacy Policy '
          'explains our data handling practices and content guidelines. By using CR7Vault, you agree '
          'to the terms outlined herein.',
    ),
    _PolicySection(
      title: 'Information We Collect',
      body:
          'We believe in complete privacy. We do not collect, transmit, store, or sell any personal '
          'information, device identifiers, or usage analytics to external servers. No account creation '
          'or login is required to use this application.',
    ),
    _PolicySection(
      title: 'Data Stored Locally on Your Device',
      body:
          'All application preferences are saved purely in local storage on your device. This includes:\n\n'
          '•  Your saved favourites list\n'
          '•  Wallpapers you explicitly choose to save to your device storage\n\n'
          'You may reset or remove this data at any time by clearing the application storage in your '
          'device settings or uninstalling the app.',
    ),
    _PolicySection(
      title: 'Device Permissions',
      body:
          'CR7Vault requests only the minimal system permissions essential to its core functions:\n\n'
          '•  Set Wallpaper: Allows the app to set your chosen image as your home screen or lock screen wallpaper.\n'
          '•  Storage (Legacy devices only): Used strictly to save wallpapers to your device picture gallery upon your direct request.\n\n'
          'The application never reads, inspects, or uploads your personal photos or documents.',
    ),
    _PolicySection(
      title: 'Fan Art, Trademarks & Intellectual Property',
      body:
          'CR7Vault is an independent tribute app created by fans for fans. All wallpapers are curated '
          'fan creations, creative commons, and public domain materials gathered for aesthetic, personal '
          'customization.\n\n'
          'All player names, club names, logos, and registered trademarks remain the exclusive property '
          'of their respective owners and rights holders. Their mention within this application is solely '
          'for identification and categorization purposes under fair use doctrine. CR7Vault is not endorsed '
          'by, affiliated with, or sponsored by Cristiano Ronaldo, FIFA, UEFA, or any football club.',
    ),
    _PolicySection(
      title: 'Copyright Infringement & Fast Takedowns',
      body:
          'We respect the intellectual property rights of all content creators and photographers. If you '
          'are the verified owner or copyright holder of any image featured in this app and wish for it '
          'to be credited or permanently removed, please contact us at:\n\n'
          '$_contactEmail\n\n'
          'Please include the specific image and verification of ownership. All valid requests are reviewed '
          'and processed promptly within 24 to 48 hours.',
    ),
    _PolicySection(
      title: 'Personal, Non-Commercial Usage',
      body:
          'All wallpapers within CR7Vault are provided solely for personal, non-commercial phone screen '
          'customization. Redistribution, resale, or commercial use is strictly prohibited.',
    ),
    _PolicySection(
      title: 'Third-Party Services',
      body:
          'This application does not contain third-party ad networks or tracking SDKs. It works locally '
          'and respects your privacy.',
    ),
    _PolicySection(
      title: 'Children\'s Privacy',
      body:
          'Because we do not gather or process any personal user data, CR7Vault does not collect '
          'information from users of any age, including children.',
    ),
    _PolicySection(
      title: 'Policy Updates',
      body:
          'We may update this policy periodically to reflect operational, legal, or regulatory standards. '
          'Any updates will be displayed directly within this screen with a revised update date.',
    ),
    _PolicySection(
      title: 'Contact Information',
      body:
          'If you have questions regarding this Privacy Policy or content takedown requests, please contact:\n\n'
          'Email: $_contactEmail',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFFBDBDBD)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            color: Color(0xFFBDBDBD),
            fontSize: 18,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: _accent.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.shieldCheck,
                    color: _accent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Last updated: $_lastUpdated',
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            for (final section in _sections) ...[
              Text(
                section.title,
                style: const TextStyle(
                  color: _accent,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                section.body,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
    );
  }
}

class _PolicySection {
  final String title;
  final String body;

  const _PolicySection({required this.title, required this.body});
}