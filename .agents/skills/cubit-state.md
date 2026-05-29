---
name: "cubit-state"
description: "Implement a Cubit with Freezed states following VNASA Flutter conventions."
---
# Skill: Cubit & State Implementation

## Context
You are implementing state management for a feature in the VNASA Flutter app using `flutter_bloc` Cubit + `freezed` sealed states.

## Cubit structure
```dart
// {feature}_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vnasa/lib.dart';

part '{feature}_state.dart';
part '{feature}_cubit.freezed.dart';

class {Feature}Cubit extends Cubit<{Feature}State> {
  final {Feature}ApiService _{feature}ApiService;

  {Feature}Cubit({required {Feature}ApiService {feature}ApiService})
      : _{feature}ApiService = {feature}ApiService,
        super(const {Feature}State.initial());

  // Methods ordered: load → submit → update → delete → private helpers
  Future<void> load{Feature}(String id) async {
    emit(const {Feature}State.loading());
    try {
      final data = await _{feature}ApiService.get{Feature}(id);
      emit({Feature}State.success(data: data));
    } catch (e) {
      emit({Feature}State.error(
        error: e is AppErrorDto ? e : AppErrorDto('Unknown error', 'unknown'),
      ));
    }
  }
}
```

## State structure (Freezed)
```dart
// {feature}_state.dart — part of {feature}_cubit.dart
part of '{feature}_cubit.dart';

@freezed
class {Feature}State with _${Feature}State {
  const factory {Feature}State.initial() = _Initial;
  const factory {Feature}State.loading() = _Loading;
  const factory {Feature}State.success({required {Feature}Dto data}) = _Success;
  const factory {Feature}State.error({required AppErrorDto error}) = _Error;
}
```

## Rules to follow
- Always emit `loading` before any async operation.
- Always emit `success` or `error` — never leave in `loading` state.
- Constructor injection for all dependencies.
- Methods ordered: load → create → update → delete → private helpers.
- Close subscriptions in `close()` override.
- Check `isClosed` before emitting if using `StreamSubscription`.

## Testing
```dart
blocTest<{Feature}Cubit, {Feature}State>(
  'emits [loading, success] when load{Feature} succeeds',
  build: () => {Feature}Cubit({feature}ApiService: mockService),
  act: (cubit) => cubit.load{Feature}('id'),
  expect: () => [
    const {Feature}State.loading(),
    isA<_Success>(),
  ],
);
```

## Checklist
1. Freezed state has `initial`, `loading`, `success`, `error` factories.
2. `loading` emitted before every async call.
3. Errors caught and emitted — never swallowed.
4. Dependencies injected via constructor.
5. `build_runner` run after adding/modifying Freezed files.
