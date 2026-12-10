#!/usr/bin/env bash
# Hook PostToolUse: sau khi Claude thêm/sửa/xóa code, format lại file
# và nhắc Claude bổ sung comment tiếng Việt.

# Claude Code gửi thông tin tool dưới dạng JSON qua stdin
file=$(jq -r '.tool_input.file_path // empty')
root="${CLAUDE_PROJECT_DIR:-$PWD}"

# Chỉ xử lý file còn tồn tại, nằm trong dự án, không thuộc node_modules
[[ -f "$file" && "$file" == "$root"/* && "$file" != */node_modules/* ]] || exit 0

# Chỉ xử lý file code
case "$file" in
  *.html | *.css | *.js | *.jsx | *.ts | *.tsx) comment=1 ;;
  *.json) comment=0 ;; # JSON không hỗ trợ comment
  *) exit 0 ;;
esac

# Format bằng Prettier cài trong dự án; lỗi thì chỉ cảnh báo rồi chạy tiếp
if ! out=$("$root/node_modules/.bin/prettier" --write "$file" 2>&1); then
  jq -n --arg m "Cảnh báo: Prettier không format được $file, bỏ qua bước format. $out" '{systemMessage: $m}'
  exit 0
fi

# Nhắc Claude viết comment tiếng Việt cho đoạn code vừa thay đổi
if [[ $comment == 1 ]]; then
  jq -n --arg f "$file" '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: ("File " + $f + " vừa được format lại (hãy Read lại trước khi sửa tiếp). Nếu đoạn code bạn vừa thêm/sửa chưa có comment tiếng Việt giải thích, hãy bổ sung comment ngắn gọn cho đoạn đó.")}}'
fi
