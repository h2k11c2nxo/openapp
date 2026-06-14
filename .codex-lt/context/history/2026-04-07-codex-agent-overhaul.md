# 2026-04-07 Codex Agent Overhaul

## Bối cảnh
Bộ `.codex/` ban đầu chủ yếu là bản copy khung từ `.claude/`, mới dừng ở mức generic và chưa phản ánh đủ architecture thật của repo.

## Những gì đã chốt
- Thêm `project_analysis.md` làm nguồn facts dùng chung cho mọi agent.
- Thêm `lessons_learned.md` làm nơi giữ pitfall bền vững.
- Bổ sung skill mới:
  - `bootstrap_flavors`
  - `routing_di_codegen`
  - `state_flow_patterns`
  - `testing_strategy`
- Rewrite skill cũ để bám vào:
  - `BasePage` / `BaseCubit`
  - `GlobalEvent`
  - `ApiGraphql` / `SsoGraphql`
  - codegen discipline
  - thực trạng repo chưa có test
- Rewrite agent read order để luôn đọc `project_analysis` trước.
- Thêm command `/test`.

## Lý do
Bộ generic trước đó không đủ để Codex xử lý các task có nuance như:
- state default `initial` vs `loaded`
- page override `buildCubit()` + `configure(...)`
- auth reset GraphQL client
- GraphQL debug tooling chỉ dùng được ở `dev/sit`
- local cache/profile và refresh chéo màn hình qua `GlobalEvent`

## Verify
- Đã rà soát toàn bộ `.codex/` để loại tham chiếu ngược sang `.claude/`.
- `AGENTS.md` đã trỏ sang `.codex/*` như nguồn canonical cho Codex.
