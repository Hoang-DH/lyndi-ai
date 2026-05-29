---
name: memory-fill
description: Điền nội dung draft memory (sau khi đã chạy memory-draft)
invokable: true
---

User đã có file draft trong `memory/` (tạo bởi `scripts/memory-draft.py`).

1. Đọc file memory user chỉ định (hoặc file mới nhất trong diff nếu họ nói "file vừa tạo").
2. Đọc git diff / thay đổi PR liên quan.
3. Cập nhật **trong file đó** (không tạo file trùng id):
   - `ai_summary` — một câu thực tế, <240 ký tự
   - Context / Decision / Constraints (MUST / MUST NOT) dựa trên diff, không suy đoán
   - `related_code` — chỉ path có trong repo; giữ path script đã thêm nếu đúng
4. Giữ `status: proposed` (ADR) hoặc status hiện tại cho đến khi reviewer merge.
5. Chạy hoặc nhắc: `python3 scripts/memory-lint.py --write-index`
6. Không commit trừ khi user yêu cầu.

Nếu thiếu thông tin để viết MUST/MUST NOT chính xác — hỏi user 1–2 câu thay vì bịa.
