---
name: State Management — BLoC / Cubit
globs: ["**/cubits/**/*.dart", "**/blocs/**/*.dart"]
description: Cubit/BLoC conventions, Freezed state definition, and interaction rules
---

# State Management — BLoC / Cubit

## Pattern: Cubit (preferred for simple use-cases)
```dart
class LoginCubit extends Cubit<LoginState> {
  final ProfileApiService _profileApiService;

  LoginCubit({required ProfileApiService profileApiService})
      : _profileApiService = profileApiService,
        super(const LoginState.initial());

  Future<void> onLogin(String loginId, String password) async {
    emit(const LoginState.loading());
    try {
      final result = await _profileApiService.login(loginId, password);
      emit(LoginState.success(data: result));
    } catch (e) {
      emit(LoginState.error(error: _profileApiService.getError(e)));
    }
  }
}
```

## State with Freezed (ALWAYS for new Cubits)
```dart
// login_state.dart
part of 'login_cubit.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success({required AuthenticationDto data}) = _Success;
  const factory LoginState.error({required AppErrorDto error}) = _Error;
}
```

## When to use Cubit vs BLoC
- **Cubit**: simpler use-cases where events map 1-to-1 to state changes (most screens).
- **BLoC**: complex event-driven flows with multiple intermediate states or event debouncing.

## State naming
- State classes: `{Feature}State` → `LoginState`, `ProfileState`
- Cubit classes: `{Feature}Cubit` → `LoginCubit`, `ProfileCubit`
- BLoC classes: `{Feature}Bloc` → `KpiReportBloc`

## Responsibilities
- Cubit contains **all business logic** for a feature — no logic in widgets.
- One Cubit per screen/feature; avoid God Cubits > ~200 lines.
- Call service methods from Cubit — never call services directly from widgets.
- Emit `loading` before async operations; emit `success` or `error` on completion.

## BlocBuilder / BlocListener usage
- `BlocBuilder`: rebuild UI on state change.
- `BlocListener`: side effects (navigate, show snackbar) — never in `build()`.
- `BlocConsumer`: when both are needed.
- Always use `buildWhen` / `listenWhen` to reduce unnecessary rebuilds.

## Cross-Cubit communication
- Cubits communicate via `StreamSubscription` to another Cubit's stream.
- Set up subscriptions in constructor; cancel in `close()`.
- Avoid direct Cubit-to-Cubit method calls — prefer streams.

## NEVER
- Business logic in widget `build()`.
- `emit()` after `close()` — check `isClosed` if necessary.
- Nested `BlocProvider` for the same Cubit type.
- Service calls directly from a widget (bypass Cubit).
