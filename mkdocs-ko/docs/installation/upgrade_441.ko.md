# 4.4.0에서 4.4.1로 업그레이드 {: #upgrading-from-440-to-441 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 프로젝트 파일 {: #project-files }

**프로젝트 공간**(root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **시스템** 범위 밖에 있으므로, 직접 개입하지 않으면 변경되지 않습니다.

프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 탐색](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

4.4.1 버전은 프로젝트 파일의 실행 코드를 변경하지 않았습니다.

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/Autoload.php**
- **app/Config/DocTypes.php**
- **app/Config/Email.php**
- **app/Config/ForeignCharacters.php**
- **app/Config/Mimes.php**
- **app/Config/Modules.php**
- **composer.json**
