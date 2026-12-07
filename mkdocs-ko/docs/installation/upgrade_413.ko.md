# 4.1.2에서 4.1.3으로 업그레이드 {: #upgrading-from-412-to-413 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 기능 변경사항 {: #breaking-enhancements }

### 캐시 TTL {: #cache-ttl }

**app/Config/Cache.php**에 새로운 값 `$ttl`이 추가되었습니다. 이 값은 60초로 하드코딩된 프레임워크 핸들러에서는 사용되지 않지만, 프로젝트와 모듈에서 유용하게 활용할 수 있습니다. 향후 릴리스에서 이 값이 하드코딩된 버전을 대체할 예정이므로, `60`으로 그대로 두거나 하드코딩된 버전에 의존하지 않도록 하십시오.

## 프로젝트 파일 {: #project-files }

프로젝트 공간(root, app, public, writable)의 일부 파일만 업데이트되었습니다. 이러한 파일들은 시스템 범위 외부에 있으므로 직접 개입하지 않으면 변경되지 않습니다. 다음 파일들이 변경되었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

- `app/Config/Cache.php`
- `spark`
