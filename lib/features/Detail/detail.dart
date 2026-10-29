import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:wally/services/wallpaper_service.dart';

class DetailScreen extends StatefulWidget {
  final String imagePath;
  final String tag;

  const DetailScreen({
    super.key,
    required this.imagePath,
    required this.tag,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;
  bool _isSaving = false;
  bool _isApplying = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final fav = await WallpaperService.isFavorite(widget.imagePath);
    if (mounted) {
      setState(() {
        _isFavorite = fav;
      });
    }
  }

  Future<void> _handleToggleFavorite() async {
    final newFav = await WallpaperService.toggleFavorite(widget.imagePath);
    if (mounted) {
      setState(() {
        _isFavorite = newFav;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E1E1E),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Text(
            newFav ? "Added to Favorites" : "Removed from Favorites",
            style: const TextStyle(color: Colors.white),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _handleSave() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final success = await WallpaperService.saveWallpaper(widget.imagePath);

    if (mounted) {
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E1E1E),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Text(
            success ? "Wallpaper saved to device Gallery & Storage" : "Failed to save wallpaper",
            style: TextStyle(color: success ? const Color(0xFF00E676) : Colors.redAccent),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showApplyDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          margin: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(ctx).padding.bottom + 16,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white12, width: 0.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Apply Wallpaper",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              _buildApplyOption(
                icon: LucideIcons.house,
                title: "Home Screen",
                onTap: () {
                  Navigator.pop(ctx);
                  _applyWallpaper(1);
                },
              ),
              _buildApplyOption(
                icon: LucideIcons.lock,
                title: "Lock Screen",
                onTap: () {
                  Navigator.pop(ctx);
                  _applyWallpaper(2);
                },
              ),
              _buildApplyOption(
                icon: LucideIcons.layers,
                title: "Both Screens",
                onTap: () {
                  Navigator.pop(ctx);
                  _applyWallpaper(3);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _buildApplyOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00E676), size: 24),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }

  Future<void> _applyWallpaper(int location) async {
    if (_isApplying) return;
    setState(() => _isApplying = true);

    final success = await WallpaperService.applyWallpaper(widget.imagePath, location: location);

    if (mounted) {
      setState(() => _isApplying = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E1E1E),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Text(
            success ? "Wallpaper applied successfully!" : "Failed to apply wallpaper",
            style: TextStyle(color: success ? const Color(0xFF00E676) : Colors.redAccent),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final topInset = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Wallpaper Fullscreen
          Positioned.fill(
            child: Hero(
              tag: widget.tag,
              child: Image.asset(
                widget.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF222222),
                    child: const Center(
                      child: Icon(LucideIcons.imageOff, color: Colors.white24, size: 48),
                    ),
                  );
                },
              ),
            ),
          ),

          // Top Back Button
          Positioned(
            top: topInset + 10,
            left: 16,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black45,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          // Bottom Action Bar (safely elevated above Android navigation keys)
          Positioned(
            bottom: bottomInset + 16,
            left: 24,
            right: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white24, width: 0.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Favorite Button (Lucide has no filled heart, so the
                  // favourite state is shown with the red colour)
                  _actionButton(
                    icon: LucideIcons.heart,
                    iconColor: _isFavorite ? Colors.redAccent : Colors.white,
                    label: "Favorite",
                    onTap: _handleToggleFavorite,
                  ),
                  // Save Button
                  _actionButton(
                    icon: _isSaving ? LucideIcons.hourglass : LucideIcons.download,
                    label: _isSaving ? "Saving..." : "Save",
                    onTap: _handleSave,
                  ),
                  // Apply Button
                  _actionButton(
                    icon: _isApplying ? LucideIcons.hourglass : LucideIcons.smartphone,
                    label: _isApplying ? "Applying..." : "Apply",
                    onTap: _showApplyDialog,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    Color iconColor = Colors.white,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }
}