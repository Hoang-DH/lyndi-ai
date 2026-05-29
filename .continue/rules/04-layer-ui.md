---
name: UI Layer — Pages & Widgets
globs: ["**/ui/**/*.dart", "**/pages/**/*.dart", "**/widgets/**/*.dart"]
description: Widget structure, BlocConsumer, Page-to-View splitting, spacing, and sizing rules
---

# UI Layer — Pages & Widgets

## Responsibilities (thin UI)
- Render state from Cubit; delegate all user interaction to Cubit methods.
- **No** business logic in widgets.
- **No** direct service calls from widgets.
- **No** raw API data parsing in `build()`.

## Page structure
```dart
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(
        oauth2manager: GetIt.instance.get(),
      ),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (error) => _showErrorSnackBar(context, error),
          success: (_) => context.navigateTo(const HomeRoute()),
        );
      },
      builder: (context, state) => _buildBody(context, state),
    );
  }

  Widget _buildBody(BuildContext context, LoginState state) { ... }
}
```

## Widget decomposition
- Extract reusable widgets to `ui/widgets/` — named descriptively: `AppButton`, `LoadingOverlay`, `ProfileAvatar`.
- Private helpers `_buildXxx()` for non-reusable sub-sections within a page.
- Keep `build()` under ~60 lines.

## Sizing & responsiveness
- Use `ScreenUtil` extensions: `.w`, `.h`, `.sp` for responsive sizing.
- Use `Gap` widget (`gap` package) for spacing instead of `SizedBox(height: x)`.
- Never hardcode pixel values without `.w`/`.h`/`.r` extension.

## Navigation
- Use `NavigationService` or a typed route via `navigation/` — never `Navigator.of(context)` directly in business logic.
- Pass only primitive types or strongly-typed objects between routes.

## NEVER
- `setState()` for state that Cubit already manages.
- Business conditionals (`if (user.role == 'admin')`) in `build()` — put in Cubit.
- `context.read<Cubit>()` inside `build()` for business logic calls (use `BlocBuilder`).
- Direct `dio` or service usage inside widgets.
