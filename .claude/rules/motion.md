---
paths:
  - "**/*.html"
  - "**/*.css"
  - "app/**"
  - "components/**"
---

# Chuyển động & animation khi scroll

## Bắt buộc: mọi section đều có animation khi scroll

- Mỗi section (kể cả hero lúc load và Footer) phải có hiệu ứng xuất hiện khi vào viewport: fade + translateY nhỏ, stagger cho các phần tử con, chạy một lần.
- Dùng một component/hook dùng chung (vd `components/ui/Reveal.tsx` dựa trên Framer Motion `whileInView` với `viewport={{ once: true }}`) để mọi section nhất quán. Với bản HTML tĩnh: một class dùng chung + `IntersectionObserver`.
- Section mới không có animation là chưa hoàn thành.
- Tôn trọng `prefers-reduced-motion`: tắt dịch chuyển, giữ hiển thị nội dung.

## Phong cách chuyển động

- Chỉ dùng: fade-in + translateY nhỏ (8–16px) khi vào viewport, hover transition 150–200ms.
- Không parallax nặng, không animation lặp vô hạn gây xao nhãng (trừ glow nền rất chậm, tuỳ chọn).
