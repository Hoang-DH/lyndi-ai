---
name: Memory workflow
alwaysApply: false
description: Ghi memory opt-in — memory-suggest, hỏi user, memory-draft, lint (nếu project có scripts/ và memory/)
---

# Engineering memory workflow

Khi user yêu cầu ghi memory / ADR / `/memory` (chỉ áp dụng nếu project có thư mục `scripts/` và `memory/`):

1. `python3 scripts/memory-suggest.py` — tóm tắt gợi ý
2. **Hỏi** user: tạo file nháp? (yes/no) — không tạo nếu no
3. yes → `python3 scripts/memory-draft.py` (hoặc `--yes --type ... --slug ...`)
4. Điền `ai_summary`, MUST/MUST NOT từ diff thật
5. `python3 scripts/memory-lint.py --write-index`
6. Không commit trừ khi user yêu cầu

Nếu không có thư mục `scripts/` hoặc `memory/`, báo cho user biết dự án hiện chưa thiết lập hệ thống engineering memory.

Cursor: rule `00-memory-workflow.mdc`. Continue: `/memory`, `/memory-fill`.
