# 4.2.0에서 4.2.1으로 업그레이드 {: #upgrading-from-420-to-421 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 필수 파일 변경사항 {: #mandatory-file-changes }

### app/Config/Mimes.php {: #appconfigmimesphp }

- **app/Config/Mimes.php**에서 파일 확장자와 MIME 타입의 매핑이 버그 수정을 위해 업데이트되었습니다. 또한 `Mimes::getExtensionFromType()`의 로직도 변경되었습니다.

## 주요 변경사항 {: #breaking-changes }

### get_cookie() {: #get_cookie }

접두사가 붙은 이름의 쿠키와 접두사 없이 동일한 이름의 쿠키가 모두 있는 경우, 이전 `get_cookie()`는 접두사 없는 쿠키를 반환하는 불명확한 동작을 가지고 있었습니다.

예를 들어, `Config\Cookie::$prefix`가 `prefix_`일 때 `test`와 `prefix_test` 두 개의 쿠키가 있는 경우:

```php
$_COOKIES = [
    'test'        => 'Non CI Cookie',
    'prefix_test' => 'CI Cookie',
];
```

이전에는 `get_cookie()`가 다음을 반환했습니다:

```php
get_cookie('test');        // returns "Non CI Cookie"
get_cookie('prefix_test'); // returns "CI Cookie"
```

이제 이 동작은 버그로 수정되어 다음과 같이 변경되었습니다:

```php
get_cookie('test');              // returns "CI Cookie"
get_cookie('prefix_test');       // returns null
get_cookie('test', false, null); // returns "Non CI Cookie"
```

이전 동작에 의존하는 경우 코드를 변경해야 합니다.

!!! note "참고"
    위의 예에서 `prefix_test` 쿠키만 있는 경우, 이전 `get_cookie('test')`도 `"CI Cookie"`를 반환했습니다.

## 주요 기능 변경사항 {: #breaking-enhancements }

## 프로젝트 파일 {: #project-files }

**프로젝트 공간**(root, app, public, writable)의 많은 파일이 업데이트되었습니다. 이러한 파일들은 **시스템** 범위 외부에 있으므로 직접 개입하지 않으면 변경되지 않습니다. 프로젝트 공간의 변경사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 찾아보기](https://packagist.org/explore/?query=codeigniter4%20updates).

!!! note "참고"
    버그 수정을 위한 매우 드문 경우를 제외하고, 프로젝트 공간 파일에 대한 변경사항은 애플리케이션을 중단시키지 않습니다. 여기에 명시된 모든 변경사항은 다음 주요 버전까지 선택 사항이며, 필수 변경사항은 위 섹션에서 다룹니다.

### 내용 변경사항 {: #content-changes }

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/Mimes.php**
