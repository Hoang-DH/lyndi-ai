---
name: memory
description: Gợi ý có cần engineering memory không; tạo nháp nếu user đồng ý (opt-in)
invokable: true
---

Bạn hỗ trợ **engineering memory** cho repo VNASA (`memory/`).

*Lưu ý: Chỉ thực hiện nếu dự án có thư mục `scripts/` và `memory/` ở thư mục gốc.*

## Bước 1 — Gợi ý (không tạo file nếu user chưa đồng ý)

Chạy trong terminal tại root repo:

```bash
python3 scripts/memory-suggest.py
```

Hiển thị kết quả cho user bằng tiếng Việt (ngắn gọn). Nếu script không tồn tại hoặc lỗi vì không có thư mục `scripts/`, thông báo cho user rằng hệ thống engineering memory chưa được cài đặt trong nhánh/thư mục này và kết thúc.

## Bước 2 — Hỏi user (bắt buộc)

Hỏi rõ:

> Bạn có muốn tạo file memory nháp cho thay đổi này không? (yes / no)

- Nếu **no** hoặc không chắc → dừng, không tạo/sửa file trong `memory/`.
- Chỉ tiếp tục khi user trả lời **yes** (hoặc chỉ định rõ `--type` / `--slug`).

## Bước 3 — Tạo nháp (khi user đồng ý)

Chạy (ưu tiên interactive nếu user chưa cho type/slug):

```bash
python3 scripts/memory-draft.py --yes --type <adr|incident|architecture|review-pattern|security|performance> --slug <kebab-slug>
```

Hoặc để script hỏi thêm:

```bash
python3 scripts/memory-draft.py
```

Có thể thêm `--git-add` nếu user muốn stage file.

**Không** commit / push trừ khi user yêu cầu rõ.

## Bước 4 — Điền nội dung (tùy chọn)

Sau khi file được tạo, mở file đó và điền:

- `ai_summary` (một câu, <240 ký tự)
- `## Context`, `## Decision` hoặc section tương ứng
- `## Constraints (MUST / MUST NOT)` — chỉ điều user/PR thật sự thay đổi

Không copy nguyên CODING_CONVENTION hoặc rules 02–14.

## Quy tắc

- `id` trong frontmatter = tên file không `.md` (script đã set).
- Chạy lại nếu cần: `python3 scripts/memory-lint.py --write-index`
