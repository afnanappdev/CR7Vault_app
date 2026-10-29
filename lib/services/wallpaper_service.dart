import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WallpaperService {
  static const MethodChannel _channel = MethodChannel('com.wally.cr7vault/wallpaper');
  static const String _keyFavorites = 'favorite_wallpapers';
  static const String _keyDownloads = 'downloaded_wallpapers';

  // --- FAVORITES ---

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyFavorites) ?? [];
  }

  static Future<bool> isFavorite(String path) async {
    final favorites = await getFavorites();
    return favorites.contains(path);
  }

  static Future<bool> toggleFavorite(String path) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_keyFavorites) ?? [];
    bool isNowFav;

    if (favorites.contains(path)) {
      favorites.remove(path);
      isNowFav = false;
    } else {
      favorites.add(path);
      isNowFav = true;
    }

    await prefs.setStringList(_keyFavorites, favorites);
    return isNowFav;
  }

  // --- DOWNLOADS / SAVE ---

  static Future<List<String>> getDownloads() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyDownloads) ?? [];
  }

  static Future<Uint8List> getImageBytes(String path) async {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      final client = HttpClient();
      final request = await client.getUrl(Uri.parse(path));
      final response = await request.close();
      final bytes = await consolidateHttpClientResponseBytes(response);
      return bytes;
    } else if (path.startsWith('assets/')) {
      final byteData = await rootBundle.load(path);
      return byteData.buffer.asUint8List();
    } else {
      final file = File(path);
      return await file.readAsBytes();
    }
  }

  static Future<bool> saveWallpaper(String path) async {
    try {
      final bytes = await getImageBytes(path);
      final fileName = 'cr7vault_${DateTime.now().millisecondsSinceEpoch}.jpg';

      // 1. Save to device app documents folder
      final dir = await getApplicationDocumentsDirectory();
      final savedFile = File('${dir.path}/$fileName');
      await savedFile.writeAsBytes(bytes);

      // 2. Save to Android public Gallery / Pictures via native channel
      if (Platform.isAndroid) {
        try {
          await _channel.invokeMethod('saveToGallery', {
            'bytes': bytes,
            'fileName': fileName,
          });
        } catch (_) {
          // Native channel fallback gracefully to local storage
        }
      }

      // 3. Persist record in SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final downloads = prefs.getStringList(_keyDownloads) ?? [];
      if (!downloads.contains(path)) {
        downloads.insert(0, path);
        await prefs.setStringList(_keyDownloads, downloads);
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  // --- APPLY WALLPAPER ---

  // location: 1 = Home Screen, 2 = Lock Screen, 3 = Both
  static Future<bool> applyWallpaper(String path, {int location = 1}) async {
    try {
      final bytes = await getImageBytes(path);

      if (Platform.isAndroid) {
        final result = await _channel.invokeMethod<bool>('setWallpaper', {
          'bytes': bytes,
          'location': location,
        });
        return result ?? false;
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
