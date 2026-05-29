---
name: Assets & Localization
globs: ["**/l10n/**", "**/gen/**", "pubspec.yaml"]
description: flutter_gen asset loading, SVG rendering guidelines, flutter_intl localization, and key naming rules
---

# Assets & Localization

## Assets (flutter_gen)
- All asset references go through generated `Assets` class from `flutter_gen_runner`.
- Never hardcode asset path strings: use `Assets.icons.back`, `Assets.images.logo`.
- After adding assets to `pubspec.yaml` → `assets/`, run:
  ```bash
  flutter pub run build_runner build --delete-conflicting-outputs
  ```

## Asset organization
```
assets/
├── icons/       ← SVG icons
├── images/      ← PNG/JPG images
└── fonts/       ← Custom font files
```

## SVG rendering
- Use `flutter_svg` + `SvgPicture.asset(Assets.icons.xxx.path)`.
- Specify `width`/`height` or `fit` — never let SVG fill unbounded space.

## Localization (flutter_intl / intl)
- All user-facing strings in `lib/l10n/*.arb` files.
- Never hardcode strings in widgets: `S.of(context).loginButton` not `'Login'`.
- After editing `.arb` files, run `flutter pub run intl_utils:generate` or let the IDE plugin handle it.
- Key naming: `camelCase`, descriptive — `loginPageTitle`, `errorNetworkMessage`.

## Fonts
- Declare fonts in `pubspec.yaml` under `flutter.fonts`.
- Reference via `AppTextStyles` / `Theme` — never inline `fontFamily: 'YuGothic'` in widgets.
- Use `ScreenUtil` `.sp` for font sizes.

## NEVER
- Hardcode asset paths as strings: `Image.asset('assets/images/logo.png')`.
- Hardcode user-visible text: `Text('Welcome back')`.
- Add assets to `assets/` without declaring in `pubspec.yaml`.
