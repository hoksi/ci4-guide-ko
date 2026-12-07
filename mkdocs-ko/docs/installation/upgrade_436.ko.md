# 4.3.5에서 4.3.6으로 업그레이드 {: #upgrading-from-435-to-436 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

- `AutoRouterInterface::getRoute()`에 새로운 두 번째 파라미터 `string $httpVerb`가 추가되었습니다. 이를 구현하는 경우 파라미터를 추가하십시오.

## 주요 기능 변경사항 {: #breaking-enhancements }

- `ValidationInterface::check()`와 `Validation::check()` 메서드의 서명이 변경되었습니다. 이를 구현하거나 확장하는 경우 서명을 업데이트하십시오.

## 프로젝트 파일 {: #project-files }

버전 4.3.6은 프로젝트 파일의 실행 가능한 코드를 변경하지 않았습니다.

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **composer.json**
