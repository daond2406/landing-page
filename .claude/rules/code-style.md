---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.js"
  - "**/*.css"
  - "**/*.html"
---

# Quy tắc code

- TypeScript `strict`, không dùng `any`.
- Server Component mặc định; chỉ thêm `"use client"` khi thực sự cần (animation, state).
- Component nhỏ, một trách nhiệm; props có type rõ ràng; không lặp class Tailwind dài — tách thành component trong `components/ui/`.
- Không dùng giá trị màu/spacing "ma thuật"; dùng token. Nếu thiếu token, thêm vào hệ thống thay vì viết tạm.
- Link ngoài: `rel="noopener noreferrer"`.
