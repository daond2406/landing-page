#!/usr/bin/env bash
# Hook PreToolUse: trước khi Claude sửa/ghi đè một file quan trọng, lưu lại bản cũ.

KEEP=20 # số bản backup giữ lại cho mỗi file

# Lấy đường dẫn file từ JSON mà Claude Code gửi qua stdin
file=$(jq -r '.tool_input.file_path // empty')
root="${CLAUDE_PROJECT_DIR:-$PWD}"

# File mới (chưa tồn tại) hoặc nằm ngoài dự án thì không cần backup
[[ -f "$file" && "$file" == "$root"/* ]] || exit 0
rel="${file#"$root"/}"

# Danh sách file quan trọng: thêm/bớt mẫu tại đây
case "$rel" in
  *.html | CLAUDE.md | package.json | .prettierrc) ;;
  .claude/settings.json | .claude/rules/* | .claude/hooks/*) ;;
  *) exit 0 ;;
esac
[[ "$rel" == node_modules/* ]] && exit 0

dir="$root/.claude/backups"
name="${rel//\//__}" # .claude/rules/a.md -> .claude__rules__a.md

# Bỏ qua nếu nội dung giống hệt bản backup gần nhất
shopt -s nullglob
old=("$dir/$name".*.bak)
(( ${#old[@]} )) && cmp -s "$file" "${old[-1]}" && exit 0

# Không backup được thì chỉ cảnh báo, vẫn cho sửa tiếp để không gián đoạn công việc
if ! { mkdir -p "$dir" && cp -p "$file" "$dir/$name.$(date +%Y%m%d-%H%M%S-%N).bak"; }; then
  jq -n --arg m "Cảnh báo: không backup được $rel, vẫn tiếp tục sửa file." '{systemMessage: $m}'
  exit 0
fi

# Xóa bớt các bản cũ nhất, chỉ giữ lại $KEEP bản
old=("$dir/$name".*.bak)
for (( i = 0; i < ${#old[@]} - KEEP; i++ )); do rm -- "${old[i]}"; done
exit 0
