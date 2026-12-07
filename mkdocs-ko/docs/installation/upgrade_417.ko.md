# 4.1.6에서 4.1.7로 업그레이드 {: #upgrading-from-416-to-417 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

- `$xssClean`이 true일 때 `get_cookie()`의 출력이 변경되었습니다. 이제 `FILTER_SANITIZE_STRING` 대신 `FILTER_SANITIZE_FULL_SPECIAL_CHARS`를 사용합니다. 이 변경이 허용 가능한지 확인하십시오. XSS 필터링 사용은 좋지 않은 방법임을 유의하십시오. XSS 공격을 완벽하게 방지하지 못합니다. 뷰에서 올바른 `$context`와 함께 `esc()`를 사용하는 것을 권장합니다.
