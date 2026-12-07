# 4.0.5에서 4.1.0 또는 4.1.1로 업그레이드 {: #upgrading-from-405-to-410-or-411 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### 레거시 오토로딩 {: #legacy-autoloading }

`Autoloader::loadLegacy()` 메서드는 원래 CodeIgniter v4로의 전환을 위한 것이었습니다. v4.1.0부터 이 지원이 제거되었습니다. 모든 클래스는 네임스페이스를 사용해야 합니다.
