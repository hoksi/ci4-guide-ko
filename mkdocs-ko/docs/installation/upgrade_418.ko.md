# 4.1.7에서 4.1.8로 업그레이드 {: #upgrading-from-417-to-418 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

- `API\ResponseTrait`의 보안 문제로 인해 모든 trait 메서드가 이제 `protected`로 범위가 지정되었습니다. 자세한 내용은 [보안 권고 GHSA-7528-7jg5-6g62](https://github.com/codeigniter4/CodeIgniter4/security/advisories/GHSA-7528-7jg5-6g62)를 참조하십시오.
