import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wally/features/Detail/detail.dart';
import 'package:wally/features/Home/category_wallpapers_screen.dart';
import 'package:wally/services/wallpaper_service.dart';

import '../About/about.dart';
import '../Disclaimer/disclaimer.dart';
import '../Privacy/privacy_policy.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Brand accent colour taken from the logo (gold)
  static const Color _accent = Color(0xFFF2B01E);
  // Flat grey background
  static const Color _bgBottom = Color(0xFF212121);

  // TODO: replace with your real Play Store link once the app is published
  static const String _appLink =
      'https://play.google.com/store/apps/details?id=com.wally.cr7vault';

  // Used to open the (currently empty) right-side drawer
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // App version shown at the bottom of the drawer (read from pubspec.yaml)
  String _appVersion = '';

  int _currentIndex = 0; // Default to Home / Latest feed
  late final PageController _pageController;
  final ScrollController _latestScrollController = ScrollController();

  final List<String> _titles = ["Latest", "Categories", "Favourites"];

  List<String> _favoriteWallpapers = [];

  // The list actually displayed in the Latest tab (shuffled on refresh)
  late List<String> _displayedLatest;

  // Curated latest wallpapers featuring all categories interleaved
  final List<String> latestWallpapers = [
    // Round 1
    'assets/images/categories/real_madrid/rm1.jpg',
    'assets/images/categories/cristiano_ronaldo/r1.jpg',
    'assets/images/categories/al_nassr/al1.jpg',
    'assets/images/categories/portugal/p1.jpg',
    'assets/images/categories/manchester_united/mu1.jpg',
    'assets/images/categories/juventus/j1.jpg',
    'assets/images/categories/achievements/ac1.jpg',
    'assets/images/categories/motivational/m1.jpg',

    // Round 2
    'assets/images/categories/cristiano_ronaldo/r2.jpg',
    'assets/images/categories/real_madrid/rm2.jpg',
    'assets/images/categories/portugal/p2.jpg',
    'assets/images/categories/al_nassr/al2.jpg',
    'assets/images/categories/juventus/j2.jpg',
    'assets/images/categories/manchester_united/mu2.jpg',
    'assets/images/categories/motivational/m2.jpg',
    'assets/images/categories/achievements/ac2.jpg',

    // Round 3
    'assets/images/categories/real_madrid/rm3.jpg',
    'assets/images/categories/cristiano_ronaldo/r3.jpg',
    'assets/images/categories/al_nassr/al3.jpg',
    'assets/images/categories/portugal/p3.jpg',
    'assets/images/categories/manchester_united/mu3.jpg',
    'assets/images/categories/juventus/j3.jpg',
    'assets/images/categories/achievements/ac3.jpg',
    'assets/images/categories/motivational/m3.jpg',

    // Round 4
    'assets/images/categories/cristiano_ronaldo/r4.jpg',
    'assets/images/categories/real_madrid/rm4.jpg',
    'assets/images/categories/portugal/p4.jpg',
    'assets/images/categories/al_nassr/al4.jpg',
    'assets/images/categories/juventus/j4.jpg',
    'assets/images/categories/manchester_united/mu4.jpg',
    'assets/images/categories/motivational/m4.jpg',
    'assets/images/categories/achievements/ac4.jpg',

    // Round 5
    'assets/images/categories/real_madrid/rm5.jpg',
    'assets/images/categories/cristiano_ronaldo/r5.jpg',
    'assets/images/categories/al_nassr/al5.jpg',
    'assets/images/categories/portugal/p5.jpg',
    'assets/images/categories/manchester_united/mu5.jpg',
    'assets/images/categories/juventus/j5.jpg',
    'assets/images/categories/achievements/ac5.jpg',
    'assets/images/categories/motivational/m5.jpg',

    // Round 6
    'assets/images/categories/cristiano_ronaldo/r6.jpg',
    'assets/images/categories/real_madrid/rm6.jpg',
    'assets/images/categories/portugal/p6.jpg',
    'assets/images/categories/al_nassr/al6.jpg',
    'assets/images/categories/juventus/j6.jpg',
    'assets/images/categories/manchester_united/mu6.jpg',
    'assets/images/categories/motivational/m6.jpg',
    'assets/images/categories/achievements/ac6.jpg',

    // Round 7
    'assets/images/categories/real_madrid/rm7.jpg',
    'assets/images/categories/cristiano_ronaldo/r7.jpg',
    'assets/images/categories/al_nassr/al7.jpg',
    'assets/images/categories/portugal/p7.jpg',
    'assets/images/categories/manchester_united/mu7.jpg',
    'assets/images/categories/juventus/j7.jpg',
    'assets/images/categories/achievements/ac7.jpg',
    'assets/images/categories/motivational/m7.jpg',

    // Round 8
    'assets/images/categories/cristiano_ronaldo/r8.jpg',
    'assets/images/categories/real_madrid/rm8.jpg',
    'assets/images/categories/portugal/p8.jpg',
    'assets/images/categories/al_nassr/al8.jpg',
    'assets/images/categories/juventus/j8.jpg',
    'assets/images/categories/manchester_united/mu8.jpg',
    'assets/images/categories/motivational/m8.jpg',
    'assets/images/categories/achievements/ac8.jpg',

    // Round 9
    'assets/images/categories/cristiano_ronaldo/r9.jpg',
    'assets/images/categories/al_nassr/al9.jpg',
    'assets/images/categories/portugal/p9.jpg',
    'assets/images/categories/manchester_united/mu9.jpg',
    'assets/images/categories/juventus/j9.jpg',
    'assets/images/categories/achievements/ac9.jpg',
    'assets/images/categories/motivational/m9.jpg',

    // Round 10
    'assets/images/categories/cristiano_ronaldo/r10.jpg',
    'assets/images/categories/al_nassr/al10.jpg',
    'assets/images/categories/portugal/p10.jpg',
    'assets/images/categories/manchester_united/mu10.jpg',
    'assets/images/categories/juventus/j10.jpg',
    'assets/images/categories/achievements/ac10.jpg',
    'assets/images/categories/motivational/m10.jpg',
  ];

  // The 8 CR7 categories with all available images
  final List<Map<String, dynamic>> categories = [
    {
      "name": "Cristiano Ronaldo",
      "banner": "assets/images/category_banners/cr7_personal_banner.jpg",
      "wallpapers": [
        "assets/images/categories/cristiano_ronaldo/r1.jpg",
        "assets/images/categories/cristiano_ronaldo/r2.jpg",
        "assets/images/categories/cristiano_ronaldo/r3.jpg",
        "assets/images/categories/cristiano_ronaldo/r4.jpg",
        "assets/images/categories/cristiano_ronaldo/r5.jpg",
        "assets/images/categories/cristiano_ronaldo/r6.jpg",
        "assets/images/categories/cristiano_ronaldo/r7.jpg",
        "assets/images/categories/cristiano_ronaldo/r8.jpg",
        "assets/images/categories/cristiano_ronaldo/r9.jpg",
        "assets/images/categories/cristiano_ronaldo/r10.jpg",
        "assets/images/category_banners/cr7_personal_wall_1.jpg",
        "assets/images/category_banners/cr7_personal_banner.jpg",
      ]
    },
    {
      "name": "Al Nassr",
      "banner": "assets/images/category_banners/al_nassr_banner.jpg",
      "wallpapers": [
        "assets/images/categories/al_nassr/al1.jpg",
        "assets/images/categories/al_nassr/al2.jpg",
        "assets/images/categories/al_nassr/al3.jpg",
        "assets/images/categories/al_nassr/al4.jpg",
        "assets/images/categories/al_nassr/al5.jpg",
        "assets/images/categories/al_nassr/al6.jpg",
        "assets/images/categories/al_nassr/al7.jpg",
        "assets/images/categories/al_nassr/al8.jpg",
        "assets/images/categories/al_nassr/al9.jpg",
        "assets/images/categories/al_nassr/al10.jpg",
        "assets/images/category_banners/al_nassr_wall_1.jpg",
        "assets/images/category_banners/al_nassr_wall_2.jpg",
        "assets/images/category_banners/al_nassr_banner.jpg",
      ]
    },
    {
      "name": "Portugal",
      "banner": "assets/images/category_banners/portugal_banner.jpg",
      "wallpapers": [
        "assets/images/categories/portugal/p1.jpg",
        "assets/images/categories/portugal/p2.jpg",
        "assets/images/categories/portugal/p3.jpg",
        "assets/images/categories/portugal/p4.jpg",
        "assets/images/categories/portugal/p5.jpg",
        "assets/images/categories/portugal/p6.jpg",
        "assets/images/categories/portugal/p7.jpg",
        "assets/images/categories/portugal/p8.jpg",
        "assets/images/categories/portugal/p9.jpg",
        "assets/images/categories/portugal/p10.jpg",
        "assets/images/category_banners/portugal_wall_1.jpg",
        "assets/images/category_banners/portugal_banner.jpg",
      ]
    },
    {
      "name": "Real Madrid",
      "banner": "assets/images/category_banners/real_madrid_banner.jpg",
      "wallpapers": [
        "assets/images/categories/real_madrid/rm1.jpg",
        "assets/images/categories/real_madrid/rm2.jpg",
        "assets/images/categories/real_madrid/rm3.jpg",
        "assets/images/categories/real_madrid/rm4.jpg",
        "assets/images/categories/real_madrid/rm5.jpg",
        "assets/images/categories/real_madrid/rm6.jpg",
        "assets/images/categories/real_madrid/rm7.jpg",
        "assets/images/categories/real_madrid/rm8.jpg",
        "assets/images/category_banners/real_madrid_banner.jpg",
      ]
    },
    {
      "name": "Manchester United",
      "banner": "assets/images/category_banners/manchester_united_banner.jpg",
      "wallpapers": [
        "assets/images/categories/manchester_united/mu1.jpg",
        "assets/images/categories/manchester_united/mu2.jpg",
        "assets/images/categories/manchester_united/mu3.jpg",
        "assets/images/categories/manchester_united/mu4.jpg",
        "assets/images/categories/manchester_united/mu5.jpg",
        "assets/images/categories/manchester_united/mu6.jpg",
        "assets/images/categories/manchester_united/mu7.jpg",
        "assets/images/categories/manchester_united/mu8.jpg",
        "assets/images/categories/manchester_united/mu9.jpg",
        "assets/images/categories/manchester_united/mu10.jpg",
        "assets/images/category_banners/manchester_united_banner.jpg",
      ]
    },
    {
      "name": "Juventus",
      "banner": "assets/images/category_banners/juventus_banner.jpg",
      "wallpapers": [
        "assets/images/categories/juventus/j1.jpg",
        "assets/images/categories/juventus/j2.jpg",
        "assets/images/categories/juventus/j3.jpg",
        "assets/images/categories/juventus/j4.jpg",
        "assets/images/categories/juventus/j5.jpg",
        "assets/images/categories/juventus/j6.jpg",
        "assets/images/categories/juventus/j7.jpg",
        "assets/images/categories/juventus/j8.jpg",
        "assets/images/categories/juventus/j9.jpg",
        "assets/images/categories/juventus/j10.jpg",
        "assets/images/category_banners/juventus_banner.jpg",
      ]
    },
    {
      "name": "Achievements",
      "banner": "assets/images/category_banners/achievements_banner.jpg",
      "wallpapers": [
        "assets/images/categories/achievements/ac1.jpg",
        "assets/images/categories/achievements/ac2.jpg",
        "assets/images/categories/achievements/ac3.jpg",
        "assets/images/categories/achievements/ac4.jpg",
        "assets/images/categories/achievements/ac5.jpg",
        "assets/images/categories/achievements/ac6.jpg",
        "assets/images/categories/achievements/ac7.jpg",
        "assets/images/categories/achievements/ac8.jpg",
        "assets/images/categories/achievements/ac9.jpg",
        "assets/images/categories/achievements/ac10.jpg",
        "assets/images/category_banners/achievements_wall_1.jpg",
        "assets/images/category_banners/achievements_banner.jpg",
      ]
    },
    {
      "name": "Motivational",
      "banner": "assets/images/category_banners/motivational_banner.jpg",
      "wallpapers": [
        "assets/images/categories/motivational/m1.jpg",
        "assets/images/categories/motivational/m2.jpg",
        "assets/images/categories/motivational/m3.jpg",
        "assets/images/categories/motivational/m4.jpg",
        "assets/images/categories/motivational/m5.jpg",
        "assets/images/categories/motivational/m6.jpg",
        "assets/images/categories/motivational/m7.jpg",
        "assets/images/categories/motivational/m8.jpg",
        "assets/images/categories/motivational/m9.jpg",
        "assets/images/categories/motivational/m10.jpg",
        "assets/images/category_banners/motivational_banner.jpg",
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    // Random order every time the app opens
    _displayedLatest = List<String>.from(latestWallpapers)..shuffle();
    _loadStorageData();
    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = info.version;
      });
    }
  }

  Future<void> _loadStorageData() async {
    final favs = await WallpaperService.getFavorites();
    if (mounted) {
      setState(() {
        _favoriteWallpapers = favs;
      });
    }
  }

  // Pull-to-refresh: reshuffles the Latest wallpapers
  Future<void> _refreshWallpapers() async {
    // Small delay so the spinner is visible
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    final shuffled = List<String>.from(latestWallpapers)..shuffle();

    setState(() {
      _displayedLatest = shuffled;
    });

    // Jump back to the top so the new order is visible
    if (_latestScrollController.hasClients) {
      _latestScrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _latestScrollController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    if (index == 2) {
      _loadStorageData();
    }
  }

  void _navigateToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  void _openDetail(String imagePath, String heroTag) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          imagePath: imagePath,
          tag: heroTag,
        ),
      ),
    );
    _loadStorageData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      extendBody: true,
      backgroundColor: _bgBottom,

      // Edge-swipe is disabled so it doesn't clash with PageView swipes;
      // it opens only from the top-right icon.
      endDrawerEnableOpenDragGesture: false,
      endDrawer: _buildDrawer(),

      body: Container(
        color: _bgBottom,
        child: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Header: logo (left) | dots + title (center) | drawer button (right)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                    child: SizedBox(
                      height: 52,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 56,
                            child: Image.asset(
                              'assets/images/applogo_wbg.png',
                              height: 48,
                              fit: BoxFit.contain,
                              alignment: Alignment.centerLeft,
                              errorBuilder: (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildIndicatorDots(),
                                const SizedBox(height: 8),
                                Text(
                                  _titles[_currentIndex],
                                  style: const TextStyle(
                                    color: Color(0xFFBDBDBD),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Drawer button (same width as the logo so the title stays centered)
                          SizedBox(
                            width: 56,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                icon: const Icon(
                                  LucideIcons.menu,
                                  size: 26,
                                  color: _accent,
                                ),
                                onPressed: () =>
                                    _scaffoldKey.currentState?.openEndDrawer(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Main Pages
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: _onPageChanged,
                      physics: const ClampingScrollPhysics(),
                      children: [
                        _buildLatestPage(),
                        _buildCategoriesPage(),
                        _buildFavoritesPage(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Soft fade so wallpapers don't clash with the floating navbar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 130,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        _bgBottom.withValues(alpha: 0),
                        _bgBottom.withValues(alpha: 0.95),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Floating pill-shaped bottom navigation bar
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(48, 0, 48, 16),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF141414).withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.55),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(icon: LucideIcons.house, index: 0, size: 24),
                _buildNavItem(icon: LucideIcons.layoutGrid, index: 1, size: 24),
                _buildNavItem(icon: LucideIcons.heart, index: 2, size: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Opens the phone's share sheet with the app link
  Future<void> _shareApp() async {
    await SharePlus.instance.share(
      ShareParams(
        text: 'Check out CR7Vault, the ultimate Cristiano Ronaldo wallpaper app! '
            'Download it here: $_appLink',
        subject: 'CR7Vault - Cristiano Ronaldo Wallpapers',
      ),
    );
  }

  // Right-side drawer: info pages, share action, and the app version at the bottom
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: _bgBottom,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(LucideIcons.info, color: _accent),
              title: const Text(
                'About',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              trailing: const Icon(
                LucideIcons.chevronRight,
                color: Colors.white24,
                size: 20,
              ),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.shieldCheck, color: _accent),
              title: const Text(
                'Privacy Policy',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              trailing: const Icon(
                LucideIcons.chevronRight,
                color: Colors.white24,
                size: 20,
              ),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.fileText, color: _accent),
              title: const Text(
                'Disclaimer',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              trailing: const Icon(
                LucideIcons.chevronRight,
                color: Colors.white24,
                size: 20,
              ),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DisclaimerScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.share2, color: _accent),
              title: const Text(
                'Share App',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              trailing: const Icon(
                LucideIcons.chevronRight,
                color: Colors.white24,
                size: 20,
              ),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                _shareApp();
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                _appVersion.isEmpty ? '' : 'Version $_appVersion',
                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SCREEN 1: Latest 2-Column Grid (pull to refresh shuffles)
  Widget _buildLatestPage() {
    return _buildWallpaperGrid(
      key: 'latest_grid',
      wallpapers: _displayedLatest,
      tagPrefix: 'latest',
      onRefresh: _refreshWallpapers,
      controller: _latestScrollController,
    );
  }

  // SCREEN 2: Categories List
  Widget _buildCategoriesPage() {
    return ListView.builder(
      key: const PageStorageKey('categories_list'),
      padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 110),
      physics: const BouncingScrollPhysics(),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        final String name = cat["name"];
        final String banner = cat["banner"];
        final List<String> catWallpapers = List<String>.from(cat["wallpapers"]);

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CategoryWallpapersScreen(
                  categoryName: name,
                  wallpapers: catWallpapers,
                ),
              ),
            ).then((_) => _loadStorageData());
          },
          child: Container(
            height: 104,
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    banner,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF2E2E2E),
                        child: const Icon(LucideIcons.image, color: Colors.white24),
                      );
                    },
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.35),
                          Colors.black.withValues(alpha: 0.35),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        shadows: [
                          Shadow(
                            color: Colors.black87,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // SCREEN 3: Favourites
  Widget _buildFavoritesPage() {
    if (_favoriteWallpapers.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(LucideIcons.heart, size: 56, color: Colors.white24),
            SizedBox(height: 14),
            Text(
              "No Favourites Yet",
              style: TextStyle(color: Colors.white70, fontSize: 17, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 6),
            Text(
              "Tap the heart icon on any wallpaper to add it here",
              style: TextStyle(color: Colors.white38, fontSize: 13),
            ),
          ],
        ),
      );
    }

    return _buildWallpaperGrid(
      key: 'favorites_grid',
      wallpapers: _favoriteWallpapers,
      tagPrefix: 'favorite',
      onRefresh: _loadStorageData,
    );
  }

  Widget _buildWallpaperGrid({
    required String key,
    required List<String> wallpapers,
    required String tagPrefix,
    Future<void> Function()? onRefresh,
    ScrollController? controller,
  }) {
    final grid = GridView.builder(
      key: PageStorageKey(key),
      controller: controller,
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 110),
      // Must always be scrollable so pull-to-refresh works
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.57,
        crossAxisSpacing: 12,
        mainAxisSpacing: 14,
      ),
      itemCount: wallpapers.length,
      itemBuilder: (context, index) {
        final imagePath = wallpapers[index];
        final heroTag = "${tagPrefix}_$index";

        return GestureDetector(
          onTap: () => _openDetail(imagePath, heroTag),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Hero(
                tag: heroTag,
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFF2C2C2C),
                      child: const Center(
                        child: Icon(LucideIcons.imageOff, color: Colors.white24),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );

    // Only wrap in RefreshIndicator when a refresh callback is given
    if (onRefresh == null) return grid;

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: _accent,
      backgroundColor: const Color(0xFF2E2E2E),
      child: grid,
    );
  }

  Widget _buildIndicatorDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_titles.length, (index) {
        final isSelected = index == _currentIndex;
        return GestureDetector(
          onTap: () => _navigateToPage(index),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? _accent : const Color(0xFF555555),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required double size,
  }) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _navigateToPage(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: 56,
        height: 44,
        decoration: BoxDecoration(
          color: isSelected
              ? _accent.withValues(alpha: 0.16)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Center(
          child: Icon(
            icon,
            size: size,
            color: isSelected ? _accent : const Color(0xFF8E8E8E),
          ),
        ),
      ),
    );
  }
}