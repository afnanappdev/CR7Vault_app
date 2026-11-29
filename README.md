# CR7Vault

**CR7Vault** is a Flutter wallpaper application featuring curated Cristiano Ronaldo HD wallpapers and fan tribute themes in a dark, gold-accented interface.

![CR7Vault App Preview](store_assets/app_preview.jpg)

## Features

- **Latest Wallpapers** — Browse a curated grid of Cristiano Ronaldo wallpapers.
- **Categories** — Explore themed collections including *Cristiano Ronaldo*, *Al Nassr*, *Portugal*, *Real Madrid*, *Manchester United*, and more.
- **Favorites** — Bookmark wallpapers locally for quick access.
- **Save to Gallery** — Save wallpapers directly to your device's gallery and local storage.
- **Apply Wallpaper** — Set wallpapers directly from the full-screen detail view.
- **App Info & Legal** — Built-in About, Privacy Policy, and Disclaimer pages accessible from the side drawer.

## Tech Stack

- **Framework:** Flutter (Dart SDK `^3.9.2`)
- **Packages:**
  - `shared_preferences` — Local persistence for favorites and downloads
  - `path_provider` — Device storage access
  - `lucide_flutter` — Iconography
  - `package_info_plus` — App version display
  - `cupertino_icons` — iOS-style icons

## Project Structure

```text
lib/
├── main.dart
├── features/
│   ├── About/          # About screen
│   ├── Detail/         # Full-screen wallpaper view, favorite, save & apply actions
│   ├── Disclaimer/     # Fan tribute disclaimer screen
│   ├── Home/           # Home feed, categories, and category wallpaper grids
│   ├── Privacy/        # Privacy policy screen
│   └── Splash/         # Splash screen
└── services/
    └── wallpaper_service.dart  # Favorites, saving, and native wallpaper channel
```

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/afnanappdev/CR7Vault_app.git
   cd CR7Vault_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Disclaimer

This is an unofficial fan-made tribute application. All images and trademarks belong to their respective owners.
