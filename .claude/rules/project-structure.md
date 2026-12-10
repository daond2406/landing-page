# Cấu trúc thư mục dự kiến

```
app/                 # routes, layout, metadata
components/
  ui/                # primitive: Button, Badge, Card, Container...
  sections/          # Hero, Services, HowItWorks, UseCases, Logos, CTA, Footer...
content/             # copy, danh sách dịch vụ, FAQ (typed data)
lib/                 # utils
public/              # ảnh, logo, og-image
screenshots/         # ảnh chụp để so sánh design (không commit)
```

Mỗi section của landing page là một component độc lập trong `components/sections/`, nhận dữ liệu từ `content/`.

## Bản HTML tĩnh hiện tại

- `index.html` — landing page; mọi nút "Liên hệ" trỏ tới `lien-he.html`.
- `lien-he.html` — form liên hệ (tên, email, SĐT, nội dung), gửi qua Web3Forms tới hello@mediax.com.vn. Hằng `ACCESS_KEY` trong script còn `TODO:`; thêm `#demo` vào URL để xem trước thông báo thành công mà không gửi dữ liệu.
