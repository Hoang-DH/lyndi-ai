# Lyndi AI Mobile - UI & UX Design Documentation

This document serves as a design context manager for the Lyndi AI mobile application. It details the project design system, screen architecture, component organization, layout guidelines, and Figma asset mappings.

---

## 1. Design System & Style Tokens

To maintain visual parity with the Figma mockups, the application enforces the following styling parameters:

### Typography
- **Core Font Family**: `YuGothic` (configured with weights `300` (Light), `400` (Regular), and `700` (Bold)).
- **Text Scaling**: Handled through `flutter_screenutil` using `.sp` for font sizing, ensuring it adapts to varying device resolutions.

### Colors
- **Main Brand Purple**: `Color(0xFF8D38FD)` (Buttons, active tag highlights, loader colors, selection states)
- **Inactive / Muted Tint**: `Color(0xFFAEAEB2)` (Unselected tabs, borders)
- **Text Primary**: `Color(0xFF19191A)` (Main titles, header titles, active capsule labels)
- **Text Secondary**: `Color(0xFF5B5B5F)` (Sub-labels, button captions)
- **Border Highlight**: `Color(0xFFE6C7FF)` (Inactive category tags borders)
- **Scaffold Background**: `Color(0xFFFFFFFF)` (Clean neutral background theme)
- **Top Pastel Backdrop Gradient**: Linear gradient from `Color(0xFFE2D4FF)` to `Color(0x00FFFFFF)` (Provides the soft sparkle overlay on the Home screen header)

### Responsive Grid Constraints
- **Design Target Size**: `375` x `812` logical pixels (iPhone X template) initialized via `ScreenUtilInit`.
- **Scaling Utilities**: Always use ScreenUtil suffixes:
  - `.w` for widths and horizontal padding/margins.
  - `.h` for heights and vertical padding/margins.
  - `.r` for circular radii (borders, container shapes).
  - `.sp` for text font sizes.

---

## 2. Screen & UI Page Architectures

The app navigates between screens registered dynamically inside [main_navigator.dart](file:///Users/ric.do/Documents/Dev/linhi-dev/Graduation/lyndi-ai/lyndi-mobile/lib/navigation/main_navigator.dart):

### A. Home Screen
- **Figma Frame Node**: [1-4405](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-4405)
- **Route**: `HomePage.routeName` (`/home`)
- **Structure**:
  - `HomePage` acts as a bottom tab scaffold housing an `IndexedStack` to transition between main pages:
    - Index 0: `HomeView` (Core dashboard)
    - Index 1: `Video Gen Page` (Placeholder)
    - Index 2: `GalleryView` (AI-generated image gallery)
    - Index 3: `AI Prompt Page` (Placeholder)
  - **Custom Widgets**:
    - `HomeAppBar`: Logo header, PRO badge with metallic gradient, and sidebar hamburger action.
    - `HomeCategoryTabs`: State-controlled quick action grid (collapsible/expandable rows of category prompts).
    - `StyleSection`: Horizontal category lists with a header containing a "More →" navigational button.
    - `HomeBottomNav`: Custom bottom tab bar with elevated drop-shadows.

### B. Video Gen Screen
- **Figma Frame Node**: [1-5169](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-5169)
- **Route**: Bottom tab index 1 (`VideoGenPage`, embedded in `HomePage`)
- **State Management**: `VideoGenCubit` / `VideoGenState` (Freezed) backed by `VideoGenApiService`
- **Structure**:
  - `VideoGenPage` wraps a `BlocProvider` that creates and immediately loads `VideoGenCubit`.
  - **Header**: Custom app bar containing "Video Gen" page title, a premium purple-to-blue gradient PRO badge, and a hamburger menu icon.
  - **Content**: Vertically scrollable `ListView` of `_VideoGenSection` widgets, each containing:
    - A bold section title (e.g. "Danceboo", "Trending", "Memory").
    - A horizontally scrollable `ListView` of portrait-format `_VideoGenCard` widgets.
  - **Video Card**: Portrait card (`140.w × 220.h`), `ClipRRect(16.r)`, with:
    - Network thumbnail image as background with loading/error fallback (dark placeholder).
    - A `LinearGradient` dark overlay on the bottom half.
    - A rounded dark pill label (`Color(0xCC1A1A1A)`) at the bottom with the video title in white.
  - **States**:
    - `initial` / `loading`: Centered brand-purple `CircularProgressIndicator`.
    - `success`: Scrollable sections grid.
    - `error`: Centered error message and Retry pill button.

### B. Style List Screen
- **Figma Frame Node**: [1-4533](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-4533)
- **Route**: `StyleListPage.routeName` (`/style-list`)
- **Structure**:
  - Opened via the "More" button inside a `StyleSection` (receives category ID arguments).
  - **Custom Widgets**:
    - Header: Standard back button action alongside localized "List" screen title.
    - Tag Filters Bar: Horizontal capsule list reflecting categories (`Monochrome`, `Trending`, `Holi Festival`). Tapping a capsule emits category state changes, highlights the active tab (brand purple with white text), and queries filtered items.
    - Vertical Listing Grid: 2-column scrollable `GridView` of `StyleCard` elements sized at `175.w` x `251.h`.

### C. Style Detail Screen
- **Figma Frame Node**: [1-5103](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-5103)
- **Route**: `StyleDetailPage.routeName` (`/style-detail`)
- **Structure**:
  - Opened by tapping on any `StyleCard` element across the Home or List views (receives `StyleCardDto` parameters).
  - **Layout**:
    - Header: Back button + Style Title text.
    - Preview Container: Sized network image (`335.w` x `340.h`) clipped with rounded corners (`24.r`).
    - Action CTA: Prominent brand purple button labeled "Choose Style" which returns to the prior screen.

### D. Select Photo Screen
- **Route**: `SelectPhotoPage.routeName` (`/select-photo`)
- **Structure**:
  - Opened via user interaction when a photo needs to be captured or chosen.
  - **Layout**:
    - **Header**: Back button, page title text ("Select Photo"), and dynamic "Next" button (brand purple when a photo is selected, muted gray otherwise).
    - **Filter Bar**: Contains a dropdown for album selection ("All Albums") and horizontal text navigation tabs ("Recent", "Portrait", etc.).
    - **Quick Template Row**:
      - **Camera Tile**: Custom dashed border (`DashedBorderPainter`) container that requests camera permissions and launches the device camera via `image_picker`.
      - **Templates**: Sized cards representing preset templates.
    - **Recent Grid**: A 4-column `GridView` displaying photos. Local and network assets are supported (`Image.file` / `Image.network`). Selection state is highlighted with a brand purple border outline.

### E. Crop Photo Screen
- **Figma Frame Node**: [1-5072](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-5072)
- **Route**: `CropPhotoPage.routeName` (`/crop-photo`)
- **Structure**:
  - Opened after a user successfully chooses a photo and clicks "Next" on the `SelectPhotoPage` (receives `AlbumPhotoDto` parameter).
  - **Layout**:
    - **Header**: Back button alongside localized "Crop" page title.
    - **Viewport Container**: Logical dimensioned container (`335.w` x `400.h`) housing the photo under a rule-of-thirds grid. By default, it initializes in **Freeform Crop Mode** with no ratio selected, and the crop box occupies 100% of the image container. The crop box border (scaffold) is styled with the brand purple color (`Color(0xFF8D38FD)`), while the inner grid lines are white.
    - **Interactive Gestures & Movement**: Supports 8-way resizing and translation:
      - Resizing: Dragging from the 4 corner handles (purple circles) or the 4 side handles (transparent borders) resizes the crop box. Resizing scales freeform by default and is locked proportionally when an aspect ratio is selected.
      - Translation: Dragging anywhere inside the crop box (the rule-of-thirds grid area) translates the entire viewport box (`left`/`top` offsets), strictly clamped to prevent moving outside the image boundaries.
    - **Ratio Selectors**: Selectable aspect ratio cards (1:1, 3:4, 9:16, 2:3) with active brand purple borders. No ratio card is selected initially.
    - **Generate CTA Button**: Purple pill button with a sparkle icon. Tapping it navigates to the `ProcessingPage` and triggers the generate API call simultaneously.
    - **Success Modal**: Renders a card containing the actual cropped portion of the selected photo, dynamically scaled and rendered using a custom positioned alignment translation Stack.

### F. Processing Screen
- **Figma Frame Node**: [1-4765](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-4765)
- **Route**: `ProcessingPage.routeName` (`/processing`)
- **Structure**:
  - Pushed from `CropPhotoPage` when the user taps Generate (receives `String imageUrl` argument).
  - **Layout**:
    - **Header**: Back button (`back.svg`) and bold "Processing" page title.
    - **Image with Overlay**: The user's selected photo rendered full-width (`335.w`) in a `ClipRRect` (`20.r`) with `AspectRatio(335/402)`. A 50% black overlay (`Color(0x80000000)`) is applied on top to dim the image.
    - **Loader**: Centered on the overlay — a pulsing 4-pointed sparkle drawn via `CustomPainter` (`_SparklePainter`) in brand purple/violet (`Color(0xFF7B61FF)`), animated with an opacity pulse loop using `AnimationController` (1400 ms, repeat reverse).
    - **Loading Text**: `"The AI is working its magic ..."` in bold white `YuGothic 16sp` centered below the sparkle.

### G. Result Screen
- **Figma Frame Node**: [1-5026](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-5026)
- **Route**: `ResultPage.routeName` (`/result`)
- **Structure**:
  - Pushed from `ProcessingPage` when generation completes successfully (receives `ResultPageArguments` parameters).
  - **Layout**:
    - **Header**: Back button alongside a purple "Done" button.
    - **Viewport Container**: Sized image preview (`335.w` x `402.h`) clipped with rounded corners (`20.r`), displaying either the original image or generated image depending on comparison state.
    - **Comparison Overlay (Flip Button)**: Floating circular container (`40.w` x `40.h`) at the bottom-right corner of the image with a custom flip SVG icon. Tapping it toggles comparison view with a fade transition.

---

### H. Gallery Screen
- **Figma Frame Node**: [1-5654](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-5654)
- **Route**: Bottom tab index 2 (`GalleryView`, embedded in `HomePage`)
- **State Management**: `GalleryCubit` / `GalleryState` (Freezed) backed by `GalleryApiService` → `GET /v1/images`
- **Structure**:
  - `GalleryView` wraps a `BlocProvider` that creates and immediately loads `GalleryCubit`.
  - **Header**: Bold `gallery_title` ("Gallery") with pastel purple gradient backdrop (matches Home).
  - **Grid**: 2-column `GridView.builder` with `childAspectRatio: 155/200`, gap `12.w`/`12.h`, supporting pull-to-refresh via `RefreshIndicator`.
  - **States**:
    - `initial` / `loading`: Centered brand-purple `CircularProgressIndicator`.
    - `success (images empty)`: `_EmptyView` — rounded icon container + `gallery_empty_message` i18n text.
    - `success (images present)`: `_GalleryGrid` with `_GalleryCard` items.
    - `error`: `_ErrorView` with message text and a Retry pill button that re-triggers `loadImages()`.
  - **Custom Widgets**:
    - `_GalleryCard`: `ClipRRect(16.r)` network image card with `loadingBuilder`, `errorBuilder`, and a subtle bottom-fade gradient overlay.

---

### I. AI Prompt Screen
- **Figma Frame Node**: [1-4405](https://www.figma.com/design/DQVOqTLRzJ1OWRxAglec8p/Graduation-Thesis?node-id=1-4405)
- **Route**: Bottom tab index 3 (`AIPromptPage`, embedded in `HomePage`)
- **State Management**: `AIPromptCubit` / `AIPromptState` (Freezed) backed by `AIPromptApiService`
- **Structure**:
  - `AIPromptPage` wraps a `BlocProvider` that creates and loads `AIPromptCubit`.
  - **Header**: Custom app bar containing "AI Prompt" page title, a premium golden gradient PRO badge, and a hamburger menu.
  - **Dashed Select Container**: Rounded dashed/dotted container allowing users to click "+ Add new photo" to select/crop a photo, leading to the selection flow (`SelectPhotoPage`).
  - **Grid**: 2-column `GridView.builder` of custom prompt cards featuring style categories (Sunset, Cartoon, Animal, Chibi).
  - **States**:
    - `initial` / `loading`: Centered brand-purple `CircularProgressIndicator`.
    - `success`: Displays the scrollable style grid, complete with cover images, titles, descriptions, and diagonal arrow action triggers.
    - `error`: Centered error message alongside a Retry pill button.

---

## 3. Figma Asset Registry

All vector icons inside the Figma thesis file are downloaded as SVGs, registered in `pubspec.yaml`, and managed inside `assets/icons/`:

| Asset Filename | Node Reference ID | Visual Description / Screen Usage |
| :--- | :--- | :--- |
| `back.svg` | `I1:4563;29:3172` / `0:222` | Header navigation back arrow |
| `home.svg` | Shared Library | Active/Inactive Bottom tab dashboard button |
| `video_gen.svg` | Shared Library | Active/Inactive Bottom tab video generation button |
| `gallery.svg` | Shared Library | Active/Inactive Bottom tab user gallery button |
| `ai_prompt.svg` | Shared Library | Active/Inactive Bottom tab prompt builder button |
| `ai_prompt_tab.svg` | Category Icons | Category Quick-tab: AI Prompt prompt selection |
| `expand.svg` | Category Icons | Category Quick-tab: Expand crop utility |
| `remove.svg` | Category Icons | Category Quick-tab: Remove element utility |
| `arrow_up.svg` | Category Icons | Arrow selector to collapse category quick tabs ("Less") |
| `arrow_down.svg` | Category Icons | Arrow selector to expand category quick tabs ("More") |
| `enhance.svg` | Category Icons | Category Quick-tab: Enhance quality utility |
| `retake.svg` | Category Icons | Category Quick-tab: Retake photo utility |
| `ai_background.svg` | Category Icons | Category Quick-tab: AI Background swap utility |
| `diamond.svg` | Core Icons | PRO membership badge logo |
| `menu.svg` | Core Icons | Hamburger header sidebar drawer toggle |
| `flip.svg` | Core Icons / Result | Toggles display between original cropped image and AI-generated image |

---

## 4. Code & Architecture Organization

Following the VNASA architectural conventions:

```
lib/
├── models/                      # DTOs and Data Classes
│   ├── base_models/             # Common API exception handlers / base structures
│   ├── home/                    # home_dto.dart (StyleCardDto, StyleSectionDto)
│   ├── select_photo/            # album_photo_dto.dart
│   ├── ai_prompt/               # ai_prompt_dto.dart (Sunset, Cartoon, Animal, Chibi)
│   └── models.dart              # Global DTOs barrel export
├── services/                    # Api Services
│   ├── home_api_service.dart    # HomeApiService abstract interface + mock data implementation
│   ├── select_photo_api_service.dart # SelectPhotoApiService implementation
│   ├── ai_prompt_api_service.dart # AIPromptApiService abstract interface + mock implementation
│   └── services.dart            # Global services barrel export
├── logic/
│   ├── cubits/                  # BLoC State Management Cubits
│   │   ├── home/                # HomeCubit & HomeState
│   │   ├── style_list/          # StyleListCubit & StyleListState
│   │   ├── select_photo/        # SelectPhotoCubit & SelectPhotoState
│   │   ├── ai_prompt/           # AIPromptCubit & AIPromptState
│   │   └── cubits.dart          # Global cubits barrel export
│   └── logic.dart               # Logic module barrel export
├── navigation/                  # Application routing
│   ├── main_navigator.dart      # MainRoute cases and Navigator configuration
│   └── navigation.dart          # Global navigation barrel export
├── l10n/                        # Localization
│   ├── intl_en.arb              # Localization keys dictionary
│   └── l10n.dart                # Localization config
└── ui/                          # Presentation Layer
    ├── pages/                   # Main Views & Screens
    │   ├── home/                # home_page.dart + widgets (home_app_bar, style_card, etc.)
    │   ├── style_list/          # style_list_page.dart
    │   ├── style_detail/        # style_detail_page.dart
    │   ├── select_photo/        # select_photo_page.dart
    │   ├── ai_prompt/           # ai_prompt_page.dart
    │   ├── result/              # result_page.dart
    │   └── pages.dart           # Pages module barrel export
    └── widgets/                 # Reusable layout widgets
```

---

## 5. UI Layout Best Practices & Guidelines

To maintain premium feel, high reliability, and pass automated widget testing constraints:

1. **Unify Barrel Exports**: When adding pages, models, services, or cubits, register their exports in their respective `pages.dart`, `models.dart`, `services.dart`, or `cubits.dart` files. Do not modify barrel headers manually if index utilities are configured in the workspace.
2. **Defensive Layout Padding**:
   - Wrap horizontal header text components inside a `Row` with `Expanded` widgets and `TextOverflow.ellipsis`. This guarantees that text will clip cleanly rather than overflowing and throwing assertions.
   - Wrap interactive navigation labels (e.g. `HomeBottomNav` buttons) in `FittedBox(fit: BoxFit.scaleDown)`. This forces the text to scale down on devices using large system scaling sizes.
3. **Use of Mocking**:
   - For image components, use `Image.network` with customized `loadingBuilder` (displaying circular load indicator) and `errorBuilder` (displaying mock placeholder icons) to gracefully handle offline/network issues.
