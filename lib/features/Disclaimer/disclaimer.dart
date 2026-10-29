import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  // Same palette as the Home screen
  static const Color _accent = Color(0xFFF2B01E);
  static const Color _bg = Color(0xFF212121);

  static const String _contactEmail = 'iamafnanktk@gmail.com';
  static const String _lastUpdated = 'October 29, 2026';

  static const List<_DisclaimerSection> _sections = [
    _DisclaimerSection(
      title: 'General Fan Tribute Notice',
      body:
          'CR7Vault is an independent fan tribute application created for enthusiasts '
          'to personalize and customize their devices with high-quality football wallpapers. '
          'By downloading or using this application, you acknowledge and agree to this disclaimer.',
    ),
    _DisclaimerSection(
      title: 'Intellectual Property & Trademarks',
      body:
          'This application is entirely unofficial. CR7Vault is not affiliated with, endorsed by, '
          'sponsored by, or specifically approved by Cristiano Ronaldo, Gestifute, Al Nassr FC, '
          'Real Madrid C.F., Manchester United F.C., Juventus F.C., the Portuguese Football Federation '
          '(FPF), FIFA, UEFA, or any associated league or sports entity.\n\n'
          'All player names, club names, team insignias, and associated logos are the registered trademarks '
          'of their respective proprietors and are referenced strictly under nominative fair use for identification '
          'and cataloging.',
    ),
    _DisclaimerSection(
      title: 'Curated Content & Ownership',
      body:
          'All wallpapers and visuals included in CR7Vault are collected from public domain fan-art, '
          'creative community contributions, and free-to-use digital art archives. We do not claim '
          'ownership, copyright, or exclusive licensing over any visual media within the app. All rights '
          'remain with their respective creators and copyright owners.',
    ),
    _DisclaimerSection(
      title: 'Personal, Non-Commercial Usage',
      body:
          'All wallpapers are provided strictly for personal device personalization. You agree not to '
          'resell, license, distribute commercially, or exploit any artwork or wallpapers downloaded from '
          'or presented in this app.',
    ),
    _DisclaimerSection(
      title: 'DMCA & Prompt Takedown Policy',
      body:
          'We strictly respect intellectual property rights and are committed to complying with the Digital '
          'Millennium Copyright Act (DMCA) and international copyright legislation. If you are a copyright owner, '
          'photographer, or artist and believe that content in this app infringes upon your copyright, please '
          'contact us with:\n\n'
          '1. Identification of the copyrighted work.\n'
          '2. The exact wallpaper/image in the app.\n'
          '3. Proof of your authorization or copyright ownership.\n\n'
          'Upon receipt of valid notice, we will permanently remove or credit the requested content within 24 to 48 hours.',
    ),
    _DisclaimerSection(
      title: 'No Warranty',
      body:
          'CR7Vault and all its content are delivered "as is" without warranty of any kind, whether express '
          'or implied. We do not guarantee uninterrupted availability and are not liable for any issues '
          'concerning device compatibility.',
    ),
    _DisclaimerSection(
      title: 'Contact Information',
      body: 'For copyright inquiries or any support requests, please contact us at:\n\n'
          '$_contactEmail',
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
          'Disclaimer',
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
                    LucideIcons.fileText,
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

class _DisclaimerSection {
  final String title;
  final String body;

  const _DisclaimerSection({required this.title, required this.body});
}