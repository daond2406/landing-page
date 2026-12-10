# Lệnh thường dùng

```bash
pnpm install
pnpm dev        # chạy dev server
pnpm build      # build production
pnpm lint       # eslint
pnpm typecheck  # tsc --noEmit
```

Trước khi báo hoàn thành một thay đổi: chạy `pnpm lint` và `pnpm typecheck`; với thay đổi UI, chạy `pnpm dev` và kiểm tra thực tế ở mobile (375px), tablet (768px), desktop (1280px+).
