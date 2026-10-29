import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  // Same palette as the Home screen
  static const Color _accent = Color(0xFFF2B01E);
  static const Color _bg = Color(0xFF212121);
  static const Color _card = Color(0xFF2C2C2C);

  // TODO: replace with your real app name and contact email before publishing
  static const String _appName = 'CR7Vault';
  static const String _contactEmail = 'iamafnanktk@gmail.com';

  String _version = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _version = info.version;
      });
    }
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: _contactEmail));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Email copied to clipboard'),
          backgroundColor: const Color(0xFF3A3A3A),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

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
          'About',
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
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            // Logo
            Center(
              child: Image.asset(
                'assets/images/applogo_wbg.png',
                height: 96,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: _accent.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.image, color: _accent, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Name + version
            const Center(
              child: Text(
                _appName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(
                _version.isEmpty ? '' : 'Version $_version',
                style: const TextStyle(color: Colors.white38, fontSize: 13),
              ),
            ),
            const SizedBox(height: 28),

            // Description
            const Text(
              'About the App',
              style: TextStyle(
                color: _accent,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'CR7Vault is a fan wallpaper app for enthusiasts. Browse the latest '
                  'wallpapers and explore them by category. Save your favourites, '
                  'download them to your phone and apply them as your home screen '
                  'or lock screen wallpaper in a few taps.\n\n'
                  'Your favourites and downloads are stored locally on your '
                  'device. The wallpapers are for personal, non-commercial use '
                  'only.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 28),

            // Contact
            const Text(
              'Contact',
              style: TextStyle(
                color: _accent,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: _card,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _copyEmail,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.mail, color: _accent, size: 20),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Text(
                          _contactEmail,
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ),
                      Icon(
                        LucideIcons.copy,
                        color: Colors.white.withValues(alpha: 0.3),
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            const Padding(
              padding: EdgeInsets.only(left: 4),
              child: Text(
                'Tap to copy. Contact us for feedback or copyright concerns.',
                style: TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}