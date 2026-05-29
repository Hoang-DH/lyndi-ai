---
name: review-flutter
description: Review Dart/Flutter theo rules VNASA (00–14) và diff hiện tại
invokable: true
---

Review diff/code VNASA (`base-flutter`). Đối chiếu `.continue/rules/` (00–14) cho mọi file trong phạm vi review.

Ưu tiên **git diff** / thay đổi user chỉ định (branch, PR, file đang mở). Nếu user nói tên branch, dùng `git diff main...<branch>` hoặc diff tương đương.

## Bắt buộc kiểm tra

- Overview & cấu trúc thư mục đúng phạm vi (**01**)
- Dart & Flutter style: Sound null safety, `const`/`final`, imports, private naming (**02**)
- State management: Cubit/BLoC pattern, Freezed state definitions, BlocConsumer/BlocBuilder/BlocListener usage (**03**)
- Layer UI: Thin UI, widget decomposition, responsiveness (ScreenUtil, Gap), typed navigation (**04**)
- Layer Service: BaseApiService extension, Dio, response parsing (BaseDataDto / BaseDataListDto), LocalService (**05**)
- Layer Model: Freezed models, JsonSerializable, camelCase vs snake_case field mapping (`fieldRename: FieldRename.snake` or `@JsonKey`), code generation build_runner check (**06**)
- Navigation: NavigationService, routing config, authentication transitions (**07**)
- DI: GetIt singleton vs factory registration, initialization, resolving at composition roots (**08**)
- Assets & l10n: generated Assets class usage, SVGs sizing, `l10n/*.arb` translation keys, no hardcoded texts/paths (**09**)
- Error handling: AppErrorDto normalization, Cubit catch block, Widget error presentation (BlocListener side-effects vs BlocBuilder error UI), logging level (**10**)
- Test: test location mirroring lib/, bloc_test, mocktail, setUp/tearDown lifecycle, AAA pattern (**11**)
- Clean code: naming express intent, control flow nested if ≤2 levels, guard clauses, no magic constants, DRY compliance (**12**)
- SOLID principles: Single Responsibility (page vs cubit vs service vs model size), Open/Closed polymorphism, dependency inversion rules (**13**)
- Boundaries: NEVER/ALWAYS communication rules, code smell detection (**14**)
- Formatting: nhắc chạy `dart format .` và `flutter analyze` trước khi commit.

## Output (markdown)

Dùng cùng ngôn ngữ user (Việt hoặc Anh).

1. Bảng:

| Vấn đề | Mức độ | Vị trí | Gợi ý sửa | Rule # |

Mức độ: `blocker` | `major` | `minor`

2. **Tóm tắt:** sẵn sàng merge hay cần sửa trước (1–2 câu).

## Quy tắc

- Không sửa code trừ khi user yêu cầu — chỉ review.
- Không commit / push.
