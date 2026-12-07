# 4.7.5에서 4.7.6으로 업그레이드 {: #upgrading-from-475-to-476 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### File 캐시 `deleteMatching()`이 더 이상 하위 디렉터리와 일치하지 않음 {: #file-cache-deletematching-no-longer-matches-subdirectories }

보안상의 이유로, `FileHandler::deleteMatching()`은 이제 캐시 디렉터리 내 파일 이름에 대해서만 패턴 일치 여부를 검사합니다. 자세한 내용은 [보안 권고 GHSA-9hf2-g3w9-pfmp](https://github.com/codeigniter4/CodeIgniter4/security/advisories/GHSA-9hf2-g3w9-pfmp)를 참조하십시오.

이전에는 패턴이 캐시 경로에 덧붙여져 `glob()`에 전달되었기 때문에, `dir/key_*`처럼 디렉터리 구분자가 포함된 패턴이 캐시 디렉터리의 하위 디렉터리에 있는 일치 파일까지 삭제했습니다. 이제 이런 패턴은 아무것도 일치시키지 않으며 메서드는 `0`을 반환합니다.

대부분의 애플리케이션은 영향을 받지 않습니다. File 핸들러는 모든 캐시 항목을 캐시 디렉터리에 직접 저장하며, 기본 `Config\Cache::$reservedCharacters`는 캐시 키에 `/`와 `\`를 금지하므로 캐시 항목이 하위 디렉터리에 저장될 수 없었습니다. 애플리케이션이 캐시 디렉터리의 하위 디렉터리에 자체 파일을 두고 `deleteMatching()`으로 제거했다면, 대신 `delete_files()` 헬퍼 함수 등으로 직접 삭제하십시오.

### `replace()`에 대한 모델 필드 보호 {: #model-field-protection-for-replace }

보안상의 이유로, `Model::replace()`는 이제 필드 보호를 적용합니다:

- 보호가 활성화되면, 전달된 기본 키를 제외하고 `$allowedFields` 범위 밖의 필드는 버려집니다. 호출자가 할당할 수 있는 필드의 비어 있지 않은 목록을 정의하십시오.
- 비어 있지 않던 입력이 필터링으로 인해 데이터가 전혀 없거나 기본 키만 남게 되면 이제 `DataException`이 발생합니다. 허용된 데이터가 전달되는지 호출부를 점검하십시오.
- 다른 컬럼이 필요한 신뢰된 작업의 경우, `protect(false)`로 보호를 명시적으로 비활성화한 뒤 작업이 끝나면 `protect(true)`로 복원하십시오.

자세한 내용과 `replace()` 관련 주의사항은 [replace()](../models/model.md#replace)를 참조하십시오.

### 네임드 바인드가 더 이상 따옴표로 묶인 값 안에서 치환되지 않음 {: #named-binds-are-no-longer-replaced-inside-quoted-values }

보안상의 이유로, 네임드 바인드 플레이스홀더(`:name:`)는 이제 SQL 파서가 쿼리의 일부로 인식하는 위치에서만 치환됩니다. 따옴표로 묶인 문자열(`'...'`, `"..."`, PostgreSQL의 `$$...$$`, Oracle의 `q'[...]'`) 안, 따옴표로 묶인 식별자(백틱, `"..."`, SQL Server 및 SQLite의 `[...]`) 안, 또는 SQL 주석(`--`, `/* */`, MySQL의 `#`) 안에 나타나는 플레이스홀더는 이제 그대로 유지됩니다. 이로써 네임드 바인드는 항상 따옴표로 묶인 문자열 안의 마커를 무시해 온 물음표 바인드와 동일하게 동작하게 됩니다. 자세한 내용은 [보안 권고 GHSA-25rf-99hr-7pmr](https://github.com/codeigniter4/CodeIgniter4/security/advisories/GHSA-25rf-99hr-7pmr)를 참조하십시오.

이전에는 이러한 플레이스홀더도 치환되었기 때문에, 이미 이스케이프되어 쿼리에 렌더링된 값(예: 서브쿼리, `$db->escape()`로 만든 커스텀 `where()` 문자열, `deleteBatch()`의 `WHERE` 바인드)이 다른 바인드의 값과 섞일 수 있었습니다.

이 변경은 플레이스홀더를 따옴표로 묶인 문자열, 따옴표로 묶인 식별자, 또는 주석 안에 배치하는 쿼리에만 영향을 줍니다. 기본 이스케이프 처리에서는 이스케이프된 값의 따옴표가 리터럴이나 식별자 안에 들어가 버려(예: `LIKE '%:name:%'`가 `LIKE '%'Rick'%'`로 컴파일됨) 애초에 의도한 SQL이 만들어지지 않았습니다. 실제로 동작이 바뀌는 쿼리는 `$db->query()`의 세 번째 매개변수나 `RawSql` 값으로 바인드의 이스케이프를 비활성화하고, 플레이스홀더가 따옴표로 묶인 문자열, 식별자, 또는 주석 안에서 치환되는 것에 의존하던 쿼리뿐입니다. 이제 플레이스홀더는 쿼리에 그대로 남습니다. 예를 들어 다음 쿼리는 이전에는 `%Rick%`를 검색했지만 이제는 문자 그대로의 문자열 `%:name:%`를 검색합니다:

```php
$db->query("SELECT * FROM users WHERE name LIKE '%:name:%'", ['name' => ['Rick', false]], false);
```

대신 값 전체가 이스케이프되도록 따옴표를 바인드되는 값 안으로 옮기십시오:

```php
$db->query('SELECT * FROM users WHERE name LIKE :name:', ['name' => '%Rick%']);
```

## 주요 기능 변경사항 {: #breaking-enhancements }

## 동작 변경사항 {: #behavior-changes }

### 파일 이름 새니타이징 {: #filename-sanitization }

`sanitize_filename()`과 `Security::sanitizeFilename()`은 이제 모든 백슬래시를 제거합니다. 일반 문자 사이의 단일 백슬래시는 이전 버전에서도 이미 제거되었으므로 `folder\file.txt`같은 경로는 결과가 동일합니다. 일반 파일 이름과 슬래시로 된 상대 경로도 변경되지 않습니다. 반복된 백슬래시, 리터럴 `\0` 시퀀스, 그리고 백슬래시를 제거함으로써 새니타이저가 제거하던 시퀀스가 드러나는 입력에 대해서는 결과가 달라질 수 있습니다.

`$relativePath = true`로 전달되는 상대 경로에는 Windows에서도 슬래시(`/`)를 사용하십시오. 애플리케이션이 이러한 입력으로 생성된 새니타이즈된 파일 이름을 저장하거나 비교한다면, 결과가 변경되었는지와 파일 이름 충돌 가능성을 확인하십시오.

## 프로젝트 파일 {: #project-files }

**프로젝트 공간** (root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

!!! note "참고"
    프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 탐색](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

#### 설정 {: #config }

- 이 릴리스에서는 설정 파일이 변경되지 않았습니다.

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- 이 릴리스에서는 프로젝트 파일이 변경되지 않았습니다.
