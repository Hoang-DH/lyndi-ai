---
name: VNASA Flutter Project Overview
alwaysApply: true
description: Tổng quan kiến trúc và quy ước chung cho Vietnam Airlines Super Application mobile (Flutter)
---

# VNASA Flutter — Project Overview

## Purpose
Flutter mobile application for **Vietnam Airlines Super Application**: authentication, KPI, profile, notifications, and more.

## Stack
- Flutter (Dart SDK ^3.9.2)
- State management: `flutter_bloc` ^9.1.1 (BLoC / Cubit pattern)
- HTTP client: `dio` ^5.9.0
- DI: `get_it` ^8.2.0
- Serialization: `json_annotation` + `json_serializable`; `freezed` + `freezed_annotation`
- Local storage: `shared_preferences` ^2.5.3
- UI: `flutter_screenutil`, `flutter_svg`, `gap`, `infinite_scroll_pagination`
- i18n: `intl` + `intl_utils` (`flutter_intl`)
- Asset generation: `flutter_gen_runner`

## `lib/` structure
| Directory | Responsibility |
|-----------|---------------|
| `ui/pages/` | Screen widgets — thin, no business logic |
| `ui/widgets/` | Reusable widget components |
| `logic/cubits/` | Cubit classes (state + use-case logic) |
| `logic/utility/` | Shared logic utilities |
| `services/` | HTTP service classes (Dio-based) |
| `models/` | Data models, DTOs, enums |
| `navigation/` | Route definitions and navigation service |
| `utils/` | Pure Dart utilities (colors, extensions, constants) |
| `l10n/` | ARB localization files |
| `gen/` | Generated asset references (flutter_gen) |

## Layer flow
```
Page/Widget → Cubit → Service → Model (DTO)
                ↓ state
             AppErrorDto / AppSuccessDto
```

## AI principles
1. Read existing code in the same feature directory before adding patterns.
2. Do not add `pubspec.yaml` dependencies without asking.
3. Use `dart format .` and `flutter analyze` after Dart changes.
4. Run `flutter pub run build_runner build --delete-conflicting-outputs` after modifying Freezed/JsonSerializable models.
5. i18n strings in `l10n/*.arb` — never hardcode user-facing text.

## Local dev
- `flutter run` (choose device)
- `flutter pub get`
- `flutter pub run build_runner build --delete-conflicting-outputs` (after model changes)
