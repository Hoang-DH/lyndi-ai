---
name: Clean Architecture Boundaries
globs: ["**/*.dart"]
description: Architectural boundaries, layer communication rules (ALWAYS/NEVER), and code smell handling
---

# Clean Architecture Boundaries

> Layer details: rules **03–11**. SOLID: **13**.

## NEVER (new code)
- Widget → direct service call (bypass Cubit).
- Widget → business logic conditionals in `build()`.
- Service → Cubit state emission or `BuildContext` usage.
- Model/DTO → UI widgets, navigation, or business rules.
- Cubit → `Navigator.of(context)` directly (use `NavigationService`).
- `catch (e) {}` with no emit / no log — always handle or rethrow.
- Hardcoded user-facing strings in widgets — use `l10n`.
- Hardcoded asset paths — use `flutter_gen` Assets.

## ALWAYS
- Flow: **Page → Cubit → Service → DTO → Model**
- Parse API responses in **Service**; emit typed states in **Cubit**; render in **Widget**.
- One Cubit per screen/feature — don't share a Cubit across unrelated screens.
- Domain errors → `AppErrorDto` → emitted as `error` state → displayed by `BlocListener`.
- Read neighboring code in the same feature directory before adding a new pattern.

## Simple design (Kent Beck)
1. Tests pass (rule **11** for important logic).
2. No duplicate logic (DRY — rule **12**).
3. Expresses intent (clear naming).
4. Minimum classes/methods — avoid premature abstraction.

## Code smells — stop and refactor

| Smell | Action |
|-------|--------|
| God Cubit / God Widget | Split into focused Cubits + smaller widgets |
| Deep nesting (`if` > 2 levels) | Guard clause + extract method — rule **12** |
| Feature envy (widget reading Cubit internals) | Move logic into Cubit |
| Shotgun surgery | Consolidate related logic into one Cubit |
| Primitive obsession | Use enums / typed models instead of raw strings |

Do NOT mass-refactor legacy code unless explicitly requested — apply only to new code and direct edits.
