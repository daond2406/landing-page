# CLAUDE.md

Website giới thiệu các **dịch vụ AI** của MediaX. Landing page một trang (có thể mở rộng thêm trang con), phong cách tối giản, hiện đại, chuyên nghiệp, lấy cảm hứng từ `resend_compressed.webp` (ảnh tham chiếu trong thư mục gốc — xem lại ảnh này khi cần quyết định về layout/nhịp điệu).

Quy tắc chi tiết nằm trong `.claude/rules/`, mỗi file một chủ đề. Các file không có `paths:` luôn được nạp; các file có `paths:` chỉ nạp khi làm việc với file khớp glob.

| File | Chủ đề | Phạm vi |
|---|---|---|
| `workflow.md` | Cách làm việc với tôi | luôn nạp |
| `language.md` | Ngôn ngữ giao tiếp, code, nội dung site | luôn nạp |
| `content-integrity.md` | Không bịa nội dung | luôn nạp |
| `tech-stack.md` | Stack mặc định | luôn nạp |
| `commands.md` | Lệnh dev/build/lint và kiểm tra trước khi hoàn thành | luôn nạp |
| `project-structure.md` | Cấu trúc thư mục | luôn nạp |
| `visual-verification.md` | Screenshot & so sánh với design gốc (bắt buộc) | UI files |
| `mobile-first.md` | Mobile-friendly & responsive (bắt buộc) | UI files |
| `motion.md` | Animation khi scroll (bắt buộc) & phong cách chuyển động | UI files |
| `design-tokens.md` | Tinh thần, theme, màu, typography, layout | UI files |
| `imagery.md` | Hình ảnh, mockup, code block | UI files |
| `page-structure.md` | Cấu trúc các section của trang | HTML/app/sections |
| `company-info.md` | Thông tin công ty MediaX | HTML/content/app |
| `code-style.md` | Quy tắc code | ts/tsx/js/css/html |
| `quality.md` | Accessibility, hiệu năng, SEO | HTML/app/components |

## Git Worktrees Workflow

Khi cần phát triển nhiều tính năng song song:

1. Tạo worktree riêng cho mỗi tính năng, đặt cạnh thư mục dự án: `git worktree add ../[project]-[feature] -b feature/[feature]`
2. Mỗi worktree là thư mục độc lập — agent chỉ làm việc trong thư mục của mình.
3. Không sửa `index.html` hoặc các file dùng chung (shared) trừ khi được yêu cầu rõ ràng.
4. Sau khi xong, commit trong branch, merge về `main`, rồi xóa worktree đã dùng.
