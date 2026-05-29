---
name: Engineering memory
alwaysApply: true
description: ADR, incidents, module boundaries — read memory/ for WHY and constraints if directory exists
---

# Engineering memory

Before large or cross-module changes, check `memory/` (if it exists in the project root):

- Module truth: `memory/architecture/modules/module-*.md`
- Decisions: `memory/adr/`
- Review traps: `memory/review-patterns/`
- Security: `memory/security/`
- Performance: `memory/performance/`

**How to code** = Flutter rules 02–14. Hướng dẫn sử dụng memory (nếu có): `memory/HUONG-DAN-SU-DUNG.md`. Index: `memory/INDEX.md`.

Skip `memory/_templates/` unless creating a new memory doc.
