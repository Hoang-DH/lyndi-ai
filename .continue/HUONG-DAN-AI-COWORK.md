# Hướng dẫn AI cowork & rules — VNASA Flutter

Tài liệu này mô tả cách dùng thư mục `.continue/` và bộ **rules** dùng chung cho team khi phát triển ứng dụng di động Flutter với AI (Continue, Cursor, Claude, GPT/Codex, …).

---

## Thư mục `.continue/` gồm gì?

```
.continue/
├── HUONG-DAN-AI-COWORK.md   ← file này (hướng dẫn đầy đủ)
├── README.md                ← trỏ nhanh tới file trên
├── config.yaml              ← config workspace Continue (models, prompts, rules inline)
├── prompts/                 ← slash /memory, /memory-fill, /review-flutter
└── rules/                   ← rules theo layer & clean code (00–14)
```

**Engineering memory** (ADR, incidents, module truth): Thư mục `memory/` (nếu có) — cấu hình rules `00-engineering-memory` và `00-memory-workflow` sẽ tự động kích hoạt.

---

## Bảng rules (`rules/`)

| # | File | Khi nào áp dụng (glob) |
|---|------|-------------------------|
| 00 | engineering-memory | Luôn — trỏ tới `memory/` (ADR, module, security, perf) |
| 00 | memory-workflow | Opt-in (không tự động) — quy trình ghi memory |
| 01 | project-overview | Luôn (`alwaysApply: true`) |
| 02 | dart-flutter-conventions | `**/*.dart` — style, null safety, const, imports |
| 03 | state-management | `**/cubits/**`, `**/blocs/**` — Cubit & Freezed states |
| 04 | layer-ui | `**/ui/**`, `**/pages/**`, `**/widgets/**` — thin UI, spacing, nav |
| 05 | layer-service | `**/services/**` — Dio ApiServices, BaseApiService |
| 06 | layer-model | `**/models/**` — DTOs, Freezed, JsonSerializable |
| 07 | layer-navigation | `**/navigation/**` — NavigationService, routes |
| 08 | di-getit | `**/initialize_dependencies.dart`, `**/*_dependencies*.dart` — GetIt registrations |
| 09 | assets-l10n | `**/l10n/**`, `**/gen/**`, `pubspec.yaml` — assets gen, ARB files |
| 10 | error-handling | `**/models/**`, `**/cubits/**` — AppErrorDto, errors flow |
| 11 | testing | `**/test/**` — test mirroring, bloc_test |
| 12 | clean-code-naming | `**/*.dart` — naming, if ≤2 tầng, DRY |
| 13 | solid-principles | `**/*.dart` — SOLID applied to Flutter |
| 14 | clean-architecture-boundaries | `**/*.dart` — NEVER/ALWAYS layer communication |

### Luồng layer

```
Page/Widget (04) → Cubit (03) → Service (05) → Model DTO (06)
                     ↓ state
             AppErrorDto (10) + i18n (09)
Side: Navigation (07), Dependency Injection (08), Testing (11)
Clean code: 12–13 · Architecture boundaries: 14
```

**Cursor:** Có thể đồng bộ cùng nội dung tại `.cursor/rules/*.mdc` (nếu dùng Cursor).

---

## 1. Continue extension (VS Code / JetBrains)

[Continue](https://continue.dev) đọc config tại `.continue/` khi mở workspace `base-flutter`.

### Cài đặt lần đầu

1. Cài extension **Continue** từ marketplace IDE.
2. Mở project `base-flutter`.
3. Cấu hình model (API key) — **global**, không commit secret:
   - macOS/Linux: `~/.continue/config.yaml`
   - Windows: `%USERPROFILE%\.continue\config.yaml`
4. Trong Continue chat: icon **⚙ / Config** → chọn config workspace **VNASA Flutter** (từ `.continue/config.yaml`).

### Rules tự load thế nào?

- File trong `.continue/rules/*.md` được inject vào prompt khi khớp `globs` hoặc `alwaysApply: true`.
- Toolbar **Rules** (icon bút) — bật/tắt từng rule.
- `config.yaml` → mục `rules:` — luôn áp dụng (ngôn ngữ, format, build_runner, …).

### Chế độ Continue

| Chế độ | Dùng khi |
|--------|----------|
| **Chat** | Hỏi đáp, review |
| **Edit** | Sửa đoạn code đã chọn |
| **Agent** | Task nhiều bước (tạo screen, refactor có giới hạn) |

### Prompts có sẵn (workspace)

Trong `.continue/config.yaml` → `prompts:` (gõ `/` trong Continue chat).

| Slash | File | Mô tả |
|-------|------|--------|
| `/review-flutter` | `.continue/prompts/review-flutter.md` | Review diff theo rules 00–14 |
| `/memory` | `.continue/prompts/memory.md` | `memory-suggest` → **hỏi yes/no** → `memory-draft` |
| `/memory-fill` | `.continue/prompts/memory-fill.md` | Điền nội dung file memory draft |
| `add-screen` | `config.yaml` (inline) | Checklist thêm một màn hình mới (Cubit, Service, Page) |

---

## 2. Cursor IDE

Cursor dùng **`.cursor/rules/*.mdc`**, nội dung đồng bộ với `.continue/rules/`.

### Cách dùng

1. Mở workspace `base-flutter`.
2. Rules tự attach theo `globs` / `alwaysApply` trong từng `.mdc`.
3. Chat / Agent / Composer: rule `01-project-overview` luôn bật; rule layer bật khi sửa file khớp glob.
4. Có thể `@` mention rule hoặc file rule cụ thể.

### Khi sửa rules

Sửa **cả hai** (hoặc sửa `.continue/rules/` rồi copy sang `.cursor/rules/`):

- Continue: `rules/NN-ten.md`
- Cursor: `rules/NN-ten.mdc`

---

## 3. Claude (Claude Code / Claude trong IDE)

Không có thư mục `.claude/rules` riêng trong repo — dùng chung bộ rules team như sau.

### Claude Code (CLI / extension)

1. Mở repo `base-flutter`.
2. File `CLAUDE.md` ở root (nếu team thêm sau) có thể trỏ: *Đọc `.continue/HUONG-DAN-AI-COWORK.md` và tuân `rules/`*.
3. Trong session, nhắc rõ:
   ```text
   Tuân thủ rules VNASA trong .continue/rules/ (đặc biệt BLoC/Cubit layer, Freezed models, GetIt registration).
   Đọc file rule liên quan trước khi sửa (ví dụ layer-ui khi sửa UI widgets).
   ```
4. Hoặc attach file: `@.continue/rules/03-state-management.md` khi làm Cubit.

### Claude qua Continue hoặc Cursor

Chọn model Claude trong Continue/Cursor — rules workspace vẫn inject như trên; **không cần cấu hình riêng** cho Claude.

---

## 4. Quy trình làm việc gợi ý

1. Mở đúng thư mục chức năng trong `lib/`.
2. Đọc 1–2 file lân cận cùng layer (Cubit, Service, Page).
3. Để IDE load rule (mở file `*page.dart` → 04, 12, 13, 14…).
4. Yêu cầu AI: *thay đổi nhỏ, đúng phạm vi, chạy code generator nếu sửa model*.
5. Với thay đổi lớn / cross-module: đọc `memory/` (nếu có) và ADR liên quan.
6. Review diff; chạy test liên quan.

---

## 5. Lệnh project thường dùng (nhắc AI)

```bash
flutter pub get                                                          # Tải dependencies
flutter pub run build_runner build --delete-conflicting-outputs        # Build Freezed / JsonSerializable
flutter pub run intl_utils:generate                                      # Sinh code i18n l10n
dart format .                                                            # Format code Dart
flutter analyze                                                          # Phân tích cú pháp & cảnh báo lint
flutter test                                                             # Chạy unit/widget test
```

---

## 6. Tài liệu tham khảo

- [Continue — Rules](https://docs.continue.dev/customize/deep-dives/rules)
- [Continue — config.yaml](https://docs.continue.dev/reference)
- README dự án: `/README.md`
