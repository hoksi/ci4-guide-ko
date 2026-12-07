# 4.2.6에서 4.2.7으로 업그레이드 {: #upgrading-from-426-to-427 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### set_cookie() {: #set_cookie }

버그로 인해 이전 버전의 `set_cookie()`와 `CodeIgniter\HTTP\Response::setCookie()`는 `Config\Cookie`의 `$secure`와 `$httponly` 값을 사용하지 않았습니다. 다음 코드는 `Config\Cookie`에서 `$secure = true`를 설정해도 secure 플래그가 있는 쿠키를 발급하지 않았습니다:

```
helper('cookie');

$cookie = [
    'name'  => $name,
    'value' => $value,
];
set_cookie($cookie);
// or
$this->response->setCookie($cookie);
```

이제 지정되지 않은 옵션에 대해 `Config\Cookie`의 값이 사용됩니다. `Config\Cookie`에서 `$secure = true`를 설정하면 위의 코드는 secure 플래그가 있는 쿠키를 발급합니다.

코드가 이 버그에 의존하는 경우 필요한 옵션을 명시적으로 지정하도록 변경하십시오:

```
$cookie = [
    'name'     => $name,
    'value'    => $value,
    'secure'   => false, // Set explicitly
    'httponly' => false, // Set explicitly
];
set_cookie($cookie);
// or
$this->response->setCookie($cookie);
```

### 기타 {: #others }

- `Time::__toString()`은 이제 로케일에 독립적입니다. 모든 로케일에서 '2022-09-07 12:00:00'과 같은 데이터베이스 호환 문자열을 반환합니다. 대부분의 로케일은 이 변경의 영향을 받지 않지만, `ar`, `fa` 등 일부 로케일에서는 `Time::__toString()`(또는 `(string) $time` 또는 암묵적 문자열 변환)이 더 이상 현지화된 날짜/시간 문자열을 반환하지 않습니다. 현지화된 날짜/시간 문자열이 필요하면 [Time::toDateTimeString()](../libraries/time.md#todatetimestring)을 대신 사용하십시오.
- 유효성 검사 규칙 `required_without`의 로직이 변경되어 별표(`*`)가 있는 필드를 유효성 검사할 때 각 배열 항목을 개별적으로 검사합니다. 규칙 메서드의 서명도 변경되었습니다. LSP를 위반하지 않도록 하위 클래스도 마찬가지로 파라미터를 업데이트해야 합니다.

## 프로젝트 파일 {: #project-files }

버전 4.2.7은 프로젝트 파일의 실행 가능한 코드를 변경하지 않았습니다.

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Common.php**
