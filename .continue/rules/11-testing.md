---
name: Testing
globs: ["**/test/**/*.dart"]
description: Test directory structure, bloc_test usage, mocktail, testing lifecycle, and AAA pattern
---

# Testing

## Location
`test/` directory — mirror `lib/` structure.
- `test/logic/cubits/` for Cubit tests
- `test/services/` for service tests
- `test/widgets/` for widget tests

## When to add tests
- **Mandatory**: state transitions, auth logic, data transformations, pagination logic.
- **Should have**: non-trivial Cubit methods, service error mapping.
- **Skip**: trivial getters, simple `fromJson` with no logic, single-line builders.

## Cubit testing (bloc_test)
```dart
void main() {
  group('LoginCubit', () {
    late LoginCubit cubit;
    late MockProfileApiService mockService;

    setUp(() {
      mockService = MockProfileApiService();
      cubit = LoginCubit(profileApiService: mockService);
    });

    tearDown(() => cubit.close());

    blocTest<LoginCubit, LoginState>(
      'emits [loading, success] when login succeeds',
      build: () => cubit,
      act: (cubit) => cubit.onLogin('user', 'pass'),
      expect: () => [
        const LoginState.loading(),
        isA<LoginState>().having((s) => s, 'success', isA<_Success>()),
      ],
    );
  });
}
```

## Widget testing
- Test that widgets render correctly for each Cubit state.
- Use `MockBloc`/`MockCubit` from `bloc_test` + `mocktail`.
- Pump with `tester.pumpAndSettle()` after interactions.

## Framework
- `flutter_test` (built-in), `bloc_test`, `mocktail` or `mockito`.
- Test method naming: `'emits [states] when condition'` (BLoC test style).
- Group tests by feature/class.

## Conventions
- Arrange-Act-Assert structure.
- Use `setUp` / `tearDown` — close cubits in `tearDown`.
- Prefer `blocTest` for Cubit/BLoC over manual `emit` testing.
