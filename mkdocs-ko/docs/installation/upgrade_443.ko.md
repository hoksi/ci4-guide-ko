# 4.4.2에서 4.4.3으로 업그레이드 {: #upgrading-from-442-to-443 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 필수 파일 변경사항 {: #mandatory-file-changes }

### error_exception.php {: #error_exceptionphp }

다음 파일은 중요한 변경사항이 있으므로 **업데이트된 버전을 반드시 애플리케이션에 병합**해야 합니다:

- **app/Views/errors/html/error_exception.php**

## 프로젝트 파일 {: #project-files }

**프로젝트 공간**(root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **시스템** 범위 밖에 있으므로, 직접 개입하지 않으면 변경되지 않습니다.

프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 탐색](https://packagist.org/explore/?query=codeigniter4%20updates).

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/Boot/development.php**
- **app/Config/Boot/production.php**
- **app/Config/Boot/testing.php**
- **app/Config/Filters.php**
- **app/Views/errors/html/error_404.php**
- **app/Views/errors/html/error_exception.php**
