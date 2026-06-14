# 2026-04-15 Codebase Bootstrap Flutter Architecture Expansion

- Time: `2026-04-15 17:13:22 +0700`
- Trigger: User yêu cầu nâng cao skill `codebase_bootstrap` để cover các loại architecture Flutter rộng hơn.
- Change type: `skill`

## Files touched
- `.codex/skills/architecture/codebase_bootstrap.md`
- `.claude/skills/architecture/codebase_bootstrap.md`

## Summary
- Mở rộng `codebase_bootstrap` từ bootstrap checklist cơ bản thành architecture landscape cho Flutter.
- Bổ sung taxonomy theo nhiều family:
  - pragmatic layered
  - clean architecture
  - feature-first
  - package-first
  - monorepo
  - microapp / super-app
  - vertical slice
  - MVVM
  - MVC / MVP
  - Bloc / Cubit
  - Riverpod
  - Provider / ChangeNotifier
  - Redux / Elm-style
  - GetX-style reuse-only
  - offline-first
  - package / plugin / SDK
- Thêm `architecture selection matrix`, `day-1 foundations`, `deferred foundations`, và guardrails để chọn kiến trúc Flutter theo bối cảnh thay vì theo trend.

## Reason
- Skill cũ đủ cho bootstrap chung nhưng chưa đủ rộng để giúp agent chọn giữa nhiều family kiến trúc Flutter trong dự án mới.

## Expected effect
- `Tech Lead` và `Coder` sẽ có khung chọn kiến trúc Flutter tốt hơn cho greenfield/new module/new package.
- Giảm khả năng chọn kiến trúc theo cảm tính hoặc over-engineer từ đầu.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
