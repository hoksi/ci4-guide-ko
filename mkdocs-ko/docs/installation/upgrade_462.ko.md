# 4.6.1에서 4.6.2로 업그레이드 {: #upgrading-from-461-to-462 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 프로젝트 파일 {: #project-files }

**프로젝트 공간** (root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

!!! note "참고"
    프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 탐색](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

#### 설정 {: #config }

- **app/Config/Autoload.php**
- **app/Config/Cache.php**
- **app/Config/Cookie.php**
- **app/Config/DocTypes.php**
- **app/Config/Logger.php**
- **app/Config/Mimes.php**
- **app/Config/Modules.php**
- **app/Config/Optimize.php**
- **app/Config/Paths.php**

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/Autoload.php**
- **app/Config/Cache.php**
- **app/Config/Cookie.php**
- **app/Config/DocTypes.php**
- **app/Config/Logger.php**
- **app/Config/Mimes.php**
- **app/Config/Modules.php**
- **app/Config/Optimize.php**
- **app/Config/Paths.php**
- **app/Views/errors/html/debug.css**
- **app/Views/errors/html/error_exception.php**
- **preload.php**
- **public/index.php**
- spark
