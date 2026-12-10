# Tech stack (mặc định, đổi khi có lý do)

- **Next.js (App Router) + TypeScript**
- **Tailwind CSS** với design tokens khai báo trong CSS variables / `tailwind.config`
- **Framer Motion** cho animation nhẹ (fade/translate khi scroll); tôn trọng `prefers-reduced-motion`
- **Font**: Geist hoặc Inter cho body/UI; heading dùng font cùng họ với tracking âm nhẹ (hoặc serif display nếu cần điểm nhấn). Dùng `next/font`.
- **Icon**: `lucide-react`
- Không thêm thư viện UI nặng (MUI, Ant…). Có thể dùng Radix primitives / shadcn/ui khi cần accessible component.
