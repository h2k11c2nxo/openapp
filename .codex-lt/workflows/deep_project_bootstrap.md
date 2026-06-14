# Deep Project Bootstrap

## Mục tiêu
Kích hoạt chế độ làm việc chuyên sâu khi task cần hiểu sâu toàn dự án hoặc chạm nhiều module.

## Trigger
- User yêu cầu “chuyên sâu” hoặc “hiểu sâu mọi dự án”.
- Task có cross-feature impact chưa rõ.
- Task lớn không thể an toàn với trace cơ bản.

## Bước thực hiện
1. Chạy `deep_project_understanding` để tạo `Deep Package`.
2. Đồng bộ `Deep Package` với:
   - `feature_source_workflows`
   - `auto_agent_execution` (nếu có multi-agent)
3. Xác định:
   - critical invariants
   - high-risk surfaces
   - dependency chain cần xử lý trước
4. Tạo work packages theo mức rủi ro:
   - P0 (must-not-break invariants)
   - P1 (core flow correctness)
   - P2 (polish/optimization)
5. Bắt buộc map từng package sang `Verification Matrix`.
6. Ghi deep package vào `context/history/` nếu task đủ lớn để tái sử dụng.

## Handoff contract
Mỗi handoff phải có:
- package id
- invariant bị ràng buộc
- expected behavior
- regression scope
- verify path

## Guardrails
- Không bỏ qua deep package ở task đã bật trigger.
- Không merge package P1/P2 khi P0 chưa rõ verify status.
- Không đóng task nếu còn invariant chưa được xác nhận trạng thái.
