# 전역 함수와 상수 {: #global-functions-and-constants }

CodeIgniter는 전역적으로 정의되어 언제든지 사용할 수 있는 몇 가지 함수와 변수를 제공합니다. 추가 라이브러리나 헬퍼를 로드할 필요가 없습니다.

## 전역 함수 {: #global-functions }

### 서비스 액세서 {: #service-accessors }

#### cache([$key]) {: #cachekey }

- **매개변수**  
    - **$key** `string` 캐시에서 가져올 항목의 캐시 이름(선택 사항)

- **반환**: 캐시 객체 또는 캐시에서 가져온 항목

- **반환 타입**: `mixed`

`$key`가 제공되지 않으면 캐시 엔진 인스턴스를 반환합니다. `$key`가 제공되면 현재 캐시에 저장된 `$key` 값을 반환하고, 값이 없으면 null을 반환합니다.

예시:

```php
<?php

$foo   = cache('foo');
$cache = cache();
```

#### config(string $name[, bool $getShared = true]) {: #configstring-name-bool-getshared-true }

- **매개변수**  
    - **$name** `string` 설정 클래스 이름입니다.
    - **$getShared** `bool` 공유 인스턴스를 반환할지 여부입니다.

- **반환**: 설정 인스턴스.

- **반환 타입**: `object|null`

Factories에서 설정 인스턴스를 가져오는 더 간단한 방법입니다.

자세한 내용은 [설정](configuration.md#config) 및 [Factories](../concepts/factories.md#config)를 참조하세요.

`config()`는 내부적으로 `Factories::config()`를 사용합니다. 첫 번째 매개변수 `$name`에 대한 자세한 내용은 [클래스 로드](../concepts/factories.md#loading-classes)를 참조하세요.

#### cookie(string $name[, string $value = ''[, array $options = []]]) {: #cookiestring-name-string-value-array-options }

- **매개변수**  
    - **$name** `string` 쿠키 이름
    - **$value** `string` 쿠키 값
    - **$options** `array` 쿠키 옵션

- **반환 타입**: `Cookie`

- **반환**: `Cookie` 인스턴스

- **예외 발생**: `CookieException`

새 Cookie 인스턴스를 생성하는 더 간단한 방법입니다.

#### cookies([array $cookies = [][, bool $getGlobal = true]]) {: #cookiesarray-cookies-bool-getglobal-true }

- **매개변수**  
    - **$cookies** `array` `getGlobal`이 `false`인 경우 이는 `CookieStore`의 생성자에 전달됩니다.
    - **$getGlobal** `bool` `false`인 경우 `CookieStore`의 새 인스턴스를 만듭니다.

- **반환 타입**: `CookieStore`

- **반환**: 현재 `Response`에 저장된 `CookieStore`의 인스턴스 또는 새 `CookieStore` 인스턴스.

`Response`가 보유한 전역 `CookieStore` 인스턴스를 가져옵니다.

#### env($key[, $default = null]) {: #envkey-default-null }

- **매개변수**  
    - **$key** `string` 가져올 환경 변수의 이름
    - **$default** `mixed` 값을 찾을 수 없을 때 반환할 기본값입니다.

- **반환**: 환경 변수, 기본값 또는 null입니다.

- **반환 타입**: `mixed`

이전에 환경에 설정된 값을 가져오거나, 찾을 수 없는 경우 기본값을 반환하는 데 사용됩니다. 불리언 값은 문자열 표현 대신 실제 불리언으로 변환됩니다.

데이터베이스 설정, API 키 등과 같이 환경 자체에 특정한 값을 설정하기 위해 **.env** 파일과 함께 사용할 때 특히 유용합니다.

#### esc($data[, $context = 'html'[, $encoding]]) {: #escdata-context-html-encoding }

- **매개변수**  
    - **$data** `string|array` 이스케이프할 정보입니다.
    - **$context** `string` 이스케이프 컨텍스트입니다. 기본값은 'html'입니다.
    - **$encoding** `string` 문자열의 문자 인코딩입니다.

- **반환**: 이스케이프된 데이터입니다.

- **반환 타입**: `mixed`

XSS 공격을 방지하기 위해 웹 페이지에 포함될 데이터를 이스케이프합니다. 실제 데이터 필터링은 Laminas Escaper 라이브러리를 사용하여 처리합니다.

`$data`가 문자열이면 단순히 이스케이프하여 반환합니다. `$data`가 배열이면 이를 순회하면서 키/값 쌍의 각 '값'을 이스케이프합니다.

유효한 컨텍스트 값: `html`, `js`, `css`, `url`, `attr`, `raw`

#### helper($filename) {: #helperfilename }

- **매개변수**  
    - **$filename** `string|array` 로드할 헬퍼 파일의 이름 또는 이름의 배열입니다.

헬퍼 파일을 로드합니다.

자세한 내용은 [헬퍼 함수](helpers.md) 페이지를 참조하세요.

#### lang($line[, $args[, $locale]]) {: #langline-args-locale }

- **매개변수**  
    - **$line** `string` 검색할 언어 파일 이름과 텍스트 키입니다.
    - **$args** `array` 자리 표시자를 대체할 데이터 배열입니다.
    - **$locale** `string` 현재 로케일 대신 사용할 다른 로케일을 지정하십시오.

- **반환**: 언어 파일의 텍스트

- **반환 타입**: `list<string>|string`

언어 파일에서 텍스트를 검색합니다.

자세한 내용은 [언어 지역화](../outgoing/localization.md#language-localization)를 참조하세요.

#### model($name[, $getShared = true[, &$conn = null]]) {: #modelname-getshared-true-conn-null }

- **매개변수**  
    - **$name** `string` 모델 클래스 이름입니다.
    - **$getShared** `boolean` 공유 인스턴스를 반환할지 여부입니다.
    - **$conn** `ConnectionInterface|null` 데이터베이스 연결.

- **반환**: 모델 인스턴스

- **반환 타입**: `object`

모델 인스턴스를 얻는 더 간단한 방법입니다.

`model()`은 내부적으로 `Factories::models()`를 사용합니다. 첫 번째 매개변수 `$name`에 대한 자세한 내용은 [클래스 로드](../concepts/factories.md#loading-classes)를 참조하세요.

[CodeIgniter의 모델 사용하기](../models/model.md#accessing-models)도 참조하세요.

#### old($key[, $default = null[, $escape = 'html']]) {: #oldkey-default-null-escape-html }

- **매개변수**  
    - **$key** `string` 확인할 이전 양식 데이터의 이름입니다.
    - **$default** `string|null` `$key`가 존재하지 않는 경우 반환할 기본값입니다.
    - **$escape** `false|string` `esc()` 컨텍스트 또는 비활성화하려면 false입니다.

- **반환**: 정의된 키의 값 또는 기본값입니다.

- **반환 타입**: `array|string|null`

양식 제출 시 "이전 입력 데이터"에 액세스하는 간단한 방법을 제공합니다.

예:

```php
<?php

// 컨트롤러에서 양식 제출 여부 확인
if (! $model->save($user)) {
    // 'withInput()'은 "이전 데이터"를 저장하도록 지정하는 것입니다.
    return redirect()->back()->withInput();
}

?>

<!-- 뷰 파일에서: -->
<input type="email" name="email" value="<?= old('email') ?>">

<!-- 또는 배열을 사용하는 경우: -->
<input type="email" name="user[email]" value="<?= old('user.email') ?>">
```

!!! note "참고"
    [폼 헬퍼](../helpers/form_helper.md)에서 `set_value()`, `set_select()`, `set_checkbox()`, `set_radio()` 함수를 사용하는 경우 이 기능이 내장되어 있습니다. 폼 헬퍼를 사용하지 않을 때만 이 함수를 사용해야 합니다.

#### session([$key]) {: #sessionkey }

- **매개변수**  
    - **$key** `string` 확인할 세션 항목의 이름입니다.

- **반환**: `$key`가 없으면 Session 객체의 인스턴스, `$key`에 대한 세션에서 발견된 값 또는 null입니다.

- **반환 타입**: `mixed`

세션 클래스에 액세스하고 저장된 값을 검색하는 편리한 방법을 제공합니다. 자세한 내용은 [세션](../libraries/sessions.md) 페이지를 참조하세요.

#### timer([$name]) {: #timername }

- **매개변수**  
    - **$name** `string` 벤치마크 포인트의 이름입니다.

- **반환**: 타이머 인스턴스

- **반환 타입**: `CodeIgniter\Debug\Timer`

Timer 클래스에 대한 빠른 액세스를 제공하는 편리한 메서드입니다. 벤치마크 포인트의 이름을 유일한 매개변수로 전달할 수 있습니다. 이 시점부터 타이머가 시작되거나, 이 이름의 타이머가 이미 실행 중인 경우 타이머가 중지됩니다.

예시:

```php
<?php

// 인스턴스 가져오기
$timer = timer();

// 타이머 시작/종료 지점 설정
timer('controller_loading');    // 타이머를 시작합니다
// ...
timer('controller_loading');    // 실행 중인 타이머를 중지합니다
```

#### view($name[, $data[, $options]]) {: #viewname-data-options }

- **매개변수**  
    - **$name** `string` 로드할 파일 이름
    - **$data** `array` 뷰 내에서 사용할 수 있는 키/값 쌍의 배열입니다.
    - **$options** `array` 렌더링 클래스에 전달될 옵션 배열입니다.

- **반환**: 뷰의 출력입니다.

- **반환 타입**: `string`

현재 RendererInterface 호환 클래스(기본적으로 [View](../outgoing/view_renderer.md) 클래스)를 가져와 지정된 뷰를 렌더링하도록 지시합니다. 컨트롤러, 라이브러리, 라우트 클로저에서 사용할 수 있는 편리한 메서드를 간단히 제공합니다.

현재 `$options` 배열 내에서 다음 옵션을 사용할 수 있습니다.

- `saveData`는 동일한 요청 내에서 `view()`에 대한 여러 호출 간에 데이터가 지속되도록 지정합니다. 데이터를 유지하지 않으려면 false를 지정하십시오.
- `cache`는 뷰를 캐시할 시간(초)을 지정합니다. 자세한 내용은 [뷰 캐싱](../outgoing/views.md#caching-views)을 참조하세요.
- `debug`를 false로 설정하면 [디버그 툴바](../testing/debugging.md#the-debug-toolbar)에 대한 디버그 코드 추가를 비활성화할 수 있습니다.

`$options` 배열은 주로 Twig와 같은 라이브러리와의 서드파티 통합을 용이하게 하기 위해 제공됩니다.

예시:

```php
<?php

$data = ['user' => $user];

echo view('user_profile', $data);
```

자세한 내용은 [뷰](../outgoing/views.md) 및 [View Renderer](../outgoing/view_renderer.md) 페이지를 참조하세요.

#### view_cell($library[, $params = null[, $ttl = 0[, $cacheName = null]]]) {: #view_celllibrary-params-null-ttl-0-cachename-null }

- **매개변수**  
    - **$library** `string`
    - **$params** `null`
    - **$ttl** `integer`
    - **$cacheName** `string|null`

- **반환**: 뷰 셀에 대해 렌더링된 HTML입니다.

- **반환 타입**: `string`

자세한 내용은 [View Cells](../outgoing/view_cells.md) 페이지를 참조하세요.

### 기타 함수 {: #miscellaneous-functions }

#### app_timezone() {: #app_timezone }

- **반환**: 애플리케이션이 날짜를 표시하도록 설정된 시간대입니다.
- **반환 타입**: `string`

애플리케이션이 날짜를 표시하도록 설정된 시간대를 반환합니다.

#### csp_script_nonce() {: #csp_script_nonce }

- **반환**: 스크립트 태그에 대한 CSP nonce 속성입니다.
- **반환 타입**: `string`

스크립트 태그의 nonce 속성을 반환합니다. 예: `nonce="Eskdikejidojdk978Ad8jf"`. [콘텐츠 보안 정책](../outgoing/csp.md#using-functions)을 참조하세요.

#### csp_style_nonce() {: #csp_style_nonce }

- **반환**: 스타일 태그에 대한 CSP nonce 속성입니다.
- **반환 타입**: `string`

스타일 태그의 nonce 속성을 반환합니다. 예: `nonce="Eskdikejidojdk978Ad8jf"`. [콘텐츠 보안 정책](../outgoing/csp.md#using-functions)을 참조하세요.

#### csrf_token() {: #csrf_token }

- **반환**: 현재 CSRF 토큰의 이름입니다.
- **반환 타입**: `string`

현재 CSRF 토큰의 이름을 반환합니다.

#### csrf_header() {: #csrf_header }

- **반환**: 현재 CSRF 토큰의 헤더 이름입니다.
- **반환 타입**: `string`

현재 CSRF 토큰의 헤더 이름을 반환합니다.

#### csrf_hash() {: #csrf_hash }

- **반환**: CSRF 해시의 현재 값입니다.
- **반환 타입**: `string`

현재 CSRF 해시 값을 반환합니다.

#### csrf_field() {: #csrf_field }

- **반환**: 모든 필수 CSRF 정보가 포함된 숨겨진 입력을 위한 HTML이 포함된 문자열입니다.
- **반환 타입**: `string`

CSRF 정보가 이미 삽입된 숨겨진 입력을 반환합니다.

```
<input type="hidden" name="{csrf_token}" value="{csrf_hash}">
```

#### csrf_meta() {: #csrf_meta }

- **반환**: 모든 필수 CSRF 정보가 포함된 메타 태그용 HTML이 포함된 문자열입니다.
- **반환 타입**: `string`

CSRF 정보가 이미 삽입된 메타 태그를 반환합니다.

```
<meta name="{csrf_header}" content="{csrf_hash}">
```

#### force_https($duration = 31536000[, $request = null[, $response = null]]) {: #force_httpsduration-31536000-request-null-response-null }

- **매개변수**  
    - **$duration** `int` 브라우저가 이 리소스에 대한 링크를 HTTPS로 변환해야 하는 시간(초)입니다.
    - **$request** `RequestInterface` 현재 요청 객체의 인스턴스입니다.
    - **$response** `ResponseInterface` 현재 Response 객체의 인스턴스입니다.

현재 페이지가 HTTPS를 통해 액세스되고 있는지 확인합니다. 그렇다면 아무 일도 일어나지 않습니다. 그렇지 않은 경우 사용자는 HTTPS를 통해 현재 URI로 다시 리디렉션됩니다. `$duration`에 대한 HTTP 요청을 HTTPS 요청으로 자동 수정하도록 최신 브라우저에 지시하는 HSTS(HTTP Strict Transport Security) 헤더를 설정합니다.

!!! note "참고"
    이 함수는 `Config\App::$forceGlobalSecureRequests`를 true로 설정할 때도 사용됩니다.

#### function_usable($functionName) {: #function_usablefunctionname }

- **매개변수**  
    - **$functionName** `string` 확인할 함수

- **반환**: 함수가 존재하고 호출해도 안전하면 true이고, 그렇지 않으면 false입니다.

- **반환 타입**: `bool`

#### is_cli() {: #is_cli }

- **반환**: 스크립트가 명령줄에서 실행되고 있으면 true이고, 그렇지 않으면 false입니다.
- **반환 타입**: `bool`

#### is_really_writable($file) {: #is_really_writablefile }

- **매개변수**  
    - **$file** `string` 확인 중인 파일 이름입니다.

- **반환**: 파일에 쓸 수 있으면 true이고, 그렇지 않으면 false입니다.

- **반환 타입**: `bool`

#### is_windows([$mock = null]) {: #is_windowsmock-null }

- **매개변수**  
    - **$mock** `bool|null` 주어진 경우 불리언이면 반환 값으로 사용됩니다.

- **반환 타입**: `bool`

플랫폼이 Windows에서 실행 중인지 감지합니다.

!!! note "참고"
    `$mock`에 제공된 불리언 값은 후속 호출에서 유지됩니다. 이 모의 값을 재설정하려면 사용자는 명시적인 `null`을 함수 호출에 전달해야 합니다. 그러면 자동 감지를 사용하도록 기능이 새로 고쳐집니다.

```php
<?php

is_windows(true);

// 일부 코드 ...

if (is_windows()) {
    // 무언가를 수행 ..
}

is_windows(null); // 재설정
```

#### log_message($level, $message [, $context]) {: #log_messagelevel-message-context }

- **매개변수**  
    - **$level** `string` 심각도 수준
    - **$message** `string` 기록할 메시지입니다.
    - **$context** `array` `$message`에서 대체되어야 하는 태그 및 해당 값의 연관 배열입니다.

- **반환**: void

- **반환 타입**: `void`

!!! note "참고"
    v4.5.0부터 반환 값이 PSR Log와 호환되도록 수정되었습니다. 이전 버전에서는 성공적으로 기록되면 `true`를 반환하고, 기록에 문제가 있으면 `false`를 반환했습니다.

**app/Config/Logger.php**에 정의된 로그 처리기를 사용하여 메시지를 기록합니다.

수준은 `emergency`, `alert`, `critical`, `error`, `warning`, `notice`, `info` 또는 `debug` 값 중 하나일 수 있습니다.

컨텍스트를 사용하여 메시지 문자열의 값을 대체할 수 있습니다. 자세한 내용은 [로깅 정보](logging.md) 페이지를 참조하세요.

#### redirect(string $route) {: #redirectstring-route }

- **매개변수**  
    - **$route** `string` 사용자를 리디렉션할 라우트 이름 또는 `Controller::method`입니다.

- **반환 타입**: `RedirectResponse`

쉽게 리디렉션을 만들 수 있도록 RedirectResponse 인스턴스를 반환합니다. 자세한 내용은 [Redirect](../outgoing/response.md#redirect)를 참조하세요.

#### remove_invisible_characters($str[, $urlEncoded = true]) {: #remove_invisible_charactersstr-urlencoded-true }

- **매개변수**  
    - **$str** `string` 입력 문자열
    - **$urlEncoded** `bool` URL로 인코딩된 문자도 제거할지 여부

- **반환**: 살균된 문자열

- **반환 타입**: `string`

이 함수는 Java\0script와 같은 ASCII 문자 사이에 널 문자가 삽입되는 것을 방지합니다.

예시:

```php
<?php

remove_invisible_characters('Java\\0script');
// 반환: 'Javascript'
```

#### request() {: #request }

!!! success "버전 4.3.0부터 사용 가능"

- **반환**: 공유 Request 객체입니다.
- **반환 타입**: `IncomingRequest|CLIRequest`

이 함수는 `Services::request()` 및 `service('request')`에 대한 래퍼입니다.

#### response() {: #response }

!!! success "버전 4.3.0부터 사용 가능"

- **반환**: 공유 Response 객체입니다.
- **반환 타입**: `Response`

이 함수는 `Services::response()` 및 `service('response')`에 대한 래퍼입니다.

#### route_to($method[, ...$params]) {: #route_tomethod-params }

- **매개변수**  
    - **$method** `string` 라우트 이름 또는 `Controller::method`
    - int|string ...`$params` 라우트에 전달될 하나 이상의 매개변수입니다. 마지막 매개변수를 사용하면 로케일을 설정할 수 있습니다.

- **반환**: 라우트 경로(baseURL에 상대적인 URI 경로)

- **반환 타입**: `string`

!!! note "참고"
    이 기능을 사용하려면 컨트롤러/메서드에 **app/Config/Routes.php**에 라우트가 정의되어 있어야 합니다.

!!! important "중요"
    `route_to()`는 사이트의 전체 URI 경로가 아닌 *라우트* 경로를 반환합니다. **baseURL**에 하위 폴더가 포함된 경우 반환 값은 연결할 URI와 동일하지 않습니다. 이 경우 대신 `url_to()`를 사용하세요. [URL 구조](urls.md#url-structure)도 참조하세요.

컨트롤러::메서드 조합을 기반으로 라우트를 생성합니다. 제공된 경우 매개변수를 적용합니다.

```php
<?php

// 라우트는 다음과 같이 정의됩니다:
$routes->get('users/(:num)/gallery/(:num)', 'Galleries::showUserGallery/$1/$2');

?>

<?php

// 사용자 ID 15, 갤러리 12로 라우트를 생성합니다:
route_to('Galleries::showUserGallery', 15, 12);
// 결과: '/users/15/gallery/12'
```

라우트 이름을 기반으로 라우트를 생성합니다.

```php
<?php

// 라우트는 다음과 같이 정의됩니다:
$routes->get('users/(:num)/gallery/(:num)', 'Galleries::showUserGallery/$1/$2', ['as' => 'user_gallery']);

?>

<?php

// 사용자 ID 15, 갤러리 12로 라우트를 생성합니다:
route_to('user_gallery', 15, 12);
// 결과: '/users/15/gallery/12'
```

v4.3.0부터 경로에 `{locale}`을 사용할 때 선택적으로 로케일 값을 마지막 매개변수로 지정할 수 있습니다.

```php
<?php

// 라우트는 다음과 같이 정의됩니다:
$routes->add(
    '{locale}/users/(:num)/gallery/(:num)',
    'Galleries::showUserGallery/$1/$2',
    ['as' => 'user_gallery'],
);

?>

<?php

// 사용자 ID 15, 갤러리 12, 로케일 en으로 라우트를 생성합니다:
route_to('user_gallery', 15, 12, 'en');
// 결과: '/en/users/15/gallery/12'
```

#### service($name[, ...$params]) {: #servicename-params }

- **매개변수**  
    - **$name** `string` 로드할 서비스의 이름
    - **$params** `mixed` 서비스 메서드에 전달할 하나 이상의 매개변수입니다.

- **반환**: 지정된 서비스 클래스의 인스턴스입니다.

- **반환 타입**: `mixed`

시스템에 정의된 모든 [Services](../concepts/services.md)에 대한 쉬운 액세스를 제공합니다. 추가 매개변수가 없으면 공유 인스턴스를 반환합니다. 매개변수가 전달되면 서비스 메서드를 직접 호출하므로, 인스턴스가 공유되는지 여부는 해당 메서드의 `$getShared` 인수와 기본값에 따라 결정됩니다.

예시:

```php
<?php

$logger   = service('logger');
$renderer = service('renderer', APPPATH . 'views/');
```

#### single_service($name [, ...$params]) {: #single_servicename-params }

- **매개변수**  
    - **$name** `string` 로드할 서비스의 이름
    - **$params** `mixed` 서비스 메서드에 전달할 하나 이상의 매개변수입니다.

- **반환**: 지정된 서비스 클래스의 인스턴스입니다.

- **반환 타입**: `mixed`

위에서 설명한 **service()** 함수와 유사하지만, 서비스 메서드의 `$getShared` 인수로 `false`를 전달하여 명시적으로 새 인스턴스를 요청합니다.

#### slash_item ( $item ) {: #slash_item-item }

- **매개변수**  
    - **$item** `string` 설정 항목 이름

- **반환**: 설정 항목 또는 항목이 존재하지 않는 경우 null

- **반환 타입**: `string|null`

슬래시가 추가된 설정 파일 항목을 가져옵니다(비어 있지 않은 경우).

#### stringify_attributes($attributes [, $js]) {: #stringify_attributesattributes-js }

- **매개변수**  
    - **$attributes** `mixed` 문자열, 키 값 쌍의 배열 또는 객체
    - **$js** `boolean` 값에 따옴표가 필요하지 않으면 true(JavaScript 스타일)

- **반환**: 쉼표로 구분된 속성 키/값 쌍을 포함하는 문자열

- **반환 타입**: `string`

문자열, 배열 또는 속성 객체를 문자열로 변환하는 데 사용되는 헬퍼 함수입니다.

## 전역 상수 {: #global-constants }

다음 상수는 애플리케이션 내 어디에서나 항상 사용할 수 있습니다.

### 핵심 상수 {: #core-constants }

#### APPPATH {: #apppath }

**app** 디렉터리의 경로입니다.

#### ROOTPATH {: #rootpath }

프로젝트 루트 디렉터리의 경로입니다. `APPPATH` 바로 위에 있습니다.

#### SYSTEMPATH {: #systempath }

**system** 디렉터리의 경로입니다.

#### FCPATH {: #fcpath }

프론트 컨트롤러가 있는 디렉터리의 경로입니다.

#### WRITEPATH {: #writepath }

**writable** 디렉터리의 경로입니다.

### 시간 상수 {: #time-constants }

#### SECOND {: #second }

1과 같습니다.

#### MINUTE {: #minute }

60과 같습니다.

#### HOUR {: #hour }

3600과 같습니다.

#### DAY {: #day }

86400과 같습니다.

#### WEEK {: #week }

604800과 같습니다.

#### MONTH {: #month }

2592000과 같습니다.

#### YEAR {: #year }

31536000과 같습니다.

#### DECADE {: #decade }

315360000과 같습니다.
