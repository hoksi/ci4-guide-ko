# 4.2.7에서 4.2.8로 업그레이드 {: #upgrading-from-427-to-428 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 프로젝트 파일 {: #project-files }

다음 파일들은 코드 또는 동작에 변경사항이 있으므로 프로젝트에서 업데이트할 것을 권장합니다:

- **app/Views/errors/html/error_exception.php**

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/Logger.php**
- **app/Views/errors/html/error_exception.php**
