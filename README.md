# md2html

Markdown 파일을 GitHub 스타일 HTML로 변환하는 Mac 터미널용 CLI 도구.

## 설치

```bash
curl -fsSL https://raw.githubusercontent.com/snowman95/md2html/main/install.sh | bash
source ~/.zshrc
```

## 사용법

```bash
md2html README.md
# → README.html 생성 후 기본 브라우저로 자동 실행
```

## 요구 사항

- macOS (zsh)
- [Homebrew](https://brew.sh) — pandoc이 없을 때 자동 설치에 사용

## 오픈소스 출처

이 도구는 **[Pandoc](https://pandoc.org)** (John MacFarlane, GPL-2.0-or-later)을 래핑합니다.  
CSS 스타일은 **[github-markdown-css](https://github.com/sindresorhus/github-markdown-css)** (Sindre Sorhus, MIT)를 CDN으로 사용합니다.  
본 스크립트 자체는 MIT 라이선스입니다.
