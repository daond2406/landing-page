---
paths:
  - "**/*.html"
  - "app/**"
  - "components/**"
---

# Chất lượng: accessibility, hiệu năng, SEO

- **Accessibility**: HTML ngữ nghĩa (`header/main/section/footer`), một `h1` mỗi trang, thứ tự heading đúng, focus ring hiển thị rõ, độ tương phản chữ ≥ WCAG AA (đặc biệt `--fg-muted` trên nền đen), điều hướng được bằng bàn phím.
- **Hiệu năng**: mục tiêu Lighthouse ≥ 95 (Performance/Accessibility/SEO). Hạn chế JS client, lazy-load ảnh dưới màn hình đầu, tránh font/ảnh thừa.
- **SEO**: `metadata` cho từng trang (title, description, Open Graph, og-image), `sitemap` và `robots`.

Responsive xem `mobile-first.md`.
