#!/usr/bin/env bash
# install.sh — md2html installer
# Wraps pandoc (https://pandoc.org, GPL-2.0+) for Markdown → HTML conversion.

set -e

ZSHRC="$HOME/.zshrc"
FUNC_NAME="md2html"

echo "==> md2html 설치 시작"

if ! command -v pandoc &>/dev/null; then
  echo "==> pandoc이 없습니다. Homebrew로 설치합니다..."
  if ! command -v brew &>/dev/null; then
    echo "오류: Homebrew가 설치되어 있지 않습니다. https://brew.sh 를 참고하세요."
    exit 1
  fi
  brew install pandoc
else
  echo "==> pandoc 확인됨: $(pandoc --version | head -1)"
fi

if grep -q "^${FUNC_NAME}()" "$ZSHRC" 2>/dev/null; then
  echo "==> ${FUNC_NAME} 함수가 이미 존재합니다. 건너뜁니다."
else
  cat >> "$ZSHRC" <<'SHELL_FUNC'

# md2html: Markdown → HTML 변환 (pandoc wrapper)
md2html() {
  if [[ -z "$1" ]]; then
    echo "사용법: md2html <파일명.md>"
    return 1
  fi
  local input="$1"
  local basename="${input%.*}"
  local output="${basename}.html"
  local css="https://cdnjs.cloudflare.com/ajax/libs/github-markdown-css/5.2.0/github-markdown.min.css"

  pandoc -s --css "$css" -o "$output" "$input" && \
    echo "변환 완료: $output" && \
    open "$output"
}
SHELL_FUNC
  echo "==> ${FUNC_NAME} 함수를 ${ZSHRC}에 추가했습니다."
fi

echo ""
echo "설치 완료! 아래 명령어로 즉시 적용하세요:"
echo "  source ~/.zshrc"
echo ""
echo "사용법: md2html README.md"
