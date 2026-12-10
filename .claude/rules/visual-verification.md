---
paths:
  - "**/*.html"
  - "**/*.css"
  - "app/**"
  - "components/**"
---

# Screenshot & so sánh với design gốc (bắt buộc)

Sau mỗi thay đổi lớn (thêm/sửa section, đổi layout, đổi theme/token):

1. Chạy `pnpm dev` (hoặc mở thẳng `index.html` nếu là bản tĩnh).
2. Chụp screenshot full-page ở desktop 1440px và mobile 375px.
3. Đối chiếu với `resend_compressed.webp` về: bố cục, nhịp khoảng trắng, typography, màu nền/chữ, glow, độ mảnh của viền.
4. Nêu rõ điểm giống/khác và sửa các điểm lệch trước khi báo hoàn thành.

Lưu screenshot vào `screenshots/` (không commit).
