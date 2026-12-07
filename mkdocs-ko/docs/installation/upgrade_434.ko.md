# 4.3.3에서 4.3.4로 업그레이드 {: #upgrading-from-433-to-434 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### 리디렉션 상태 코드 {: #redirect-status-code }

- 버그 수정으로 인해 리디렉션의 상태 코드가 변경될 수 있습니다. [ChangeLog v4.3.4](../changelogs/v4.3.4.md#redirect-status-code)를 확인하고, 원하는 코드가 아닌 경우 [상태 코드를 지정](../outgoing/response.md#redirect-status-code)하십시오.

### Forge::modifyColumn()과 NULL {: #forgemodifycolumn-and-null }

버그 수정으로 인해 [$forge->modifyColumn()](../dbmgmt/forge.md#forge-modifycolumn)의 결과에서 NULL 제약 조건이 변경될 수 있습니다. [Change Log](../changelogs/v4.3.4.md#forgemodifycolumn)를 참조하십시오. 원하는 NULL 제약 조건을 설정하려면 `Forge::modifyColumn()`에서 항상 `null` 키를 지정하도록 변경하십시오.

이전 버전에서 버그로 인해 예기치 않은 NULL 제약 조건이 변경되었을 수 있음에 유의하십시오.

## 프로젝트 파일 {: #project-files }

**프로젝트 공간** (root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 찾아보기](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

#### 설정 {: #config }

- **app/Config/Generators.php**

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/App.php**
- **app/Config/Generators.php**
- **composer.json**
- **public/index.php**
