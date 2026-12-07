# CodeIgniter4 한국어 가이드 — MkDocs 이관 (진행 중)

업스트림 CodeIgniter4가 v4.7.7부터 사용자 가이드를 Sphinx/reStructuredText에서
MkDocs Material + Markdown으로 전환했습니다. 이 디렉터리는 그 새 체계에
맞춰 한국어 가이드를 이관하는 작업 공간입니다. 기존 `Codeigniter4/`
(Sphinx 빌드 산출물)는 당분간 그대로 운영에 남아있고, 이 디렉터리가
검증을 마치면 그걸 대체합니다.

## 구조

- `mkdocs.yml` — 업스트림 설정 + `mkdocs-static-i18n` 플러그인(suffix 방식,
  `page.md` 영문 / `page.ko.md` 한국어) + `attr_list` 확장(앵커 고정용)
- `docs/` — 영문 원본(업스트림 v4.7.7에서 그대로 복사) + 한국어 번역
  (`*.ko.md`). `changelogs/`는 이번 1차 이관 범위에서 제외(과거 릴리스
  노트 전용, 별도 배치로 추후 처리)
- `pin_anchors.py` — 번역된 제목의 자동 생성 anchor id가 영문과 달라지는
  문제를 막기 위해, 영문 빌드 결과의 실제 heading id를 그대로 한국어
  제목에 `{: #slug }`로 고정하는 스크립트. **영문 콘텐츠를 한 번
  빌드한 뒤** 실행해야 함 (`mkdocs build` → `python pin_anchors.py`).

## 번역 방식

기존 Sphinx+gettext(.po) 프로젝트(`CodeIgniter4` 포크의
`user_guide_src/source/locale/ko`)에 있던 번역을 재사용해서 포팅했습니다
(전체 90~98% 재사용, 나머지는 4.7.7 신규 콘텐츠 신규 번역). gettext와
달리 이 구조는 원문 변경을 자동으로 감지해주지 않습니다 — **향후 버전
업데이트 시마다 영문 `.md`의 git diff를 사람이 직접 확인해서 변경분만
한국어에 반영**해야 합니다.

### TODO: staleness 추적 스크립트

각 `.ko.md` 상단에 "이 번역은 원문 커밋 `<hash>` 기준"이라는 메타데이터를
기록해두고, 원문이 그 이후 커밋이 있으면 자동으로 "갱신 필요" 목록을
뽑아주는 도구. 아직 구현 전 — 다음 작업으로 예정.

## 로컬 빌드

```bash
python3 -m venv .venv
.venv/bin/pip install mkdocs mkdocs-material mkdocs-static-i18n pymdown-extensions beautifulsoup4
.venv/bin/mkdocs build
```
