---
paths:
  - "**/*.html"
  - "**/*.css"
  - "tailwind.config.*"
  - "app/**"
  - "components/**"
---

# Design system: tinh thần, màu, typography, layout

Tham chiếu: `resend_compressed.webp`.

## Tinh thần

Tối giản, nhiều khoảng trắng (negative space), tập trung vào typography và một vài điểm nhấn ánh sáng. Cảm giác "developer-grade, premium". Ít màu, ít viền, ít trang trí. Mỗi section chỉ có **một** thông điệp chính.

## Theme

- **Dark-first**: nền gần đen (`#000` – `#0A0A0A`), không dùng xám nhạt làm nền chính.
- Chỉ làm light mode khi tôi yêu cầu.

## Màu (tokens — đặt tên semantic, không dùng hex trực tiếp trong component)

| Token | Giá trị gợi ý | Dùng cho |
|---|---|---|
| `--bg` | `#000000` | nền trang |
| `--bg-elevated` | `#0A0A0A` – `#111111` | card, panel |
| `--border` | `rgba(255,255,255,0.08)` | viền 1px mảnh |
| `--fg` | `#FAFAFA` | heading, text chính |
| `--fg-muted` | `#A1A1AA` | mô tả, text phụ |
| `--fg-subtle` | `#71717A` | caption, meta |
| `--accent` | chọn 1 màu duy nhất (TBD) | CTA phụ, highlight nhỏ |

- Nút chính: nền trắng, chữ đen. Nút phụ: viền `--border`, nền trong suốt.
- Dùng **gradient/glow rất tinh tế** (radial, opacity thấp) làm điểm nhấn phía sau hero hoặc section đặc biệt — như quả cầu phát sáng trong ảnh tham chiếu. Không dùng gradient sặc sỡ, không neon.

## Typography

- Hero heading: rất lớn (`clamp(3rem, 8vw, 5.5rem)`), `font-weight` 500–600, `letter-spacing: -0.03em`, `line-height` ~1.05, căn giữa.
- Section heading: `2.25–3rem`, cùng kiểu.
- Body: 16–18px, `--fg-muted`, `line-height` 1.6, độ rộng tối đa ~60ch.
- Nhãn nhỏ (eyebrow): 12–13px, uppercase hoặc mono, `--fg-subtle`.

## Layout

- Container tối đa ~1120–1200px, căn giữa; padding ngang 16px (mobile) / 24px (desktop).
- Section cách nhau lớn: `py-24` → `py-40`.
- Bố cục chủ yếu **căn giữa, một cột**; dùng lưới 2–3 cột cho card dịch vụ.
- Card: nền `--bg-elevated`, viền 1px `--border`, bo góc 12–16px, hover tăng nhẹ độ sáng viền. Không đổ bóng nặng.
- Bo góc nhất quán: 8px (input/nút), 12–16px (card), full (badge).
