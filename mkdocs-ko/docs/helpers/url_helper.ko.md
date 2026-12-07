# URL 헬퍼 {: #url-helper }

URL 헬퍼 파일에는 URL 작업을 지원하는 함수가 포함되어 있습니다.

## 헬퍼 로드 {: #loading-this-helper }

이 헬퍼는 모든 요청 시 프레임워크에 의해 자동으로 로드됩니다.

## 사용 가능한 함수 {: #available-functions }

다음 함수들을 사용할 수 있습니다:

#### site_url([$uri = ''[, $protocol = null[, $altConfig = null]]]) {: #site_urluri-protocol-null-altconfig-null }

- **매개변수**  
    - **$uri** `array|string` URI 문자열 또는 URI 세그먼트 배열.
    - **$protocol** `string` 프로토콜(예: `'http'` 또는 `'https'`). 빈 문자열 `''`을 설정하면 프로토콜 상대 링크가 반환됩니다.
    - \Config\App `$altConfig` 사용할 대체 설정.

- **반환값**: 사이트 URL

- **반환 타입**: `string`

!!! note "참고"
    v4.3.0부터 `Config\App::$allowedHostnames`를 설정하면 현재 URL이 일치할 때 해당 호스트명이 설정된 URL을 반환합니다.

설정 파일에 지정된 사이트 URL을 반환합니다. **index.php** 파일(또는 설정 파일의 `Config\App::$indexPage`에 설정한 값)이 URL에 추가되며, 함수에 전달하는 URI 세그먼트도 추가됩니다.

URL이 변경될 경우 페이지의 이식성을 높이기 위해 로컬 URL을 생성할 때는 항상 이 함수를 사용하는 것이 좋습니다.

세그먼트는 선택적으로 문자열 또는 배열 형태로 함수에 전달할 수 있습니다. 다음은 문자열 예입니다:

```php
<?php

echo site_url('news/local/123');
```

위 예는 다음과 같은 결과를 반환합니다: **http://example.com/index.php/news/local/123**

다음은 배열로 전달된 세그먼트의 예입니다:

```php
<?php

$segments = ['news', 'local', '123'];
echo site_url($segments);
```

다른 설정 기본 설정을 포함하는 다른 사이트의 URL을 생성하는 경우 대체 설정이 유용할 수 있습니다. 프레임워크 자체의 단위 테스트에 사용합니다.

#### base_url([$uri = ''[, $protocol = null]]) {: #base_urluri-protocol-null }

- **매개변수**  
    - **$uri** `array|string` URI 문자열 또는 URI 세그먼트 배열.
    - **$protocol** `string` 프로토콜(예: `'http'` 또는 `'https'`). 빈 문자열 `''`을 설정하면 프로토콜 상대 링크가 반환됩니다.

- **반환값**: 기본 URL

- **반환 타입**: `string`

!!! note "참고"
    v4.3.0부터 `Config\App::$allowedHostnames`를 설정하면 현재 URL이 일치할 때 해당 호스트명이 설정된 URL을 반환합니다.

!!! note "참고"
    이전 버전에서는 인수 없이 호출하면 끝에 슬래시(`/`)가 없는 기본 URL을 반환했습니다. 이 버그가 수정되어 v4.3.2부터는 끝에 슬래시가 있는 기본 URL을 반환합니다.

설정 파일에 지정된 사이트 기본 URL을 반환합니다. 예:

```php
<?php

echo base_url();
```

이 함수는 `Config\App::$indexPage`가 추가되지 않는다는 점을 제외하고 `site_url()`과 동일한 결과를 반환합니다.

또한 `site_url()`과 마찬가지로 세그먼트를 문자열 또는 배열로 제공할 수 있습니다. 다음은 문자열 예입니다:

```php
<?php

// Returns like `http://example.com/blog/post/123`
echo base_url('blog/post/123');
```

위 예는 다음과 같은 결과를 반환합니다: **http://example.com/blog/post/123**

두 번째 매개변수로 빈 문자열 `''`을 전달하면 프로토콜 상대 링크를 반환합니다:

```php
<?php

// Returns like `//example.com/blog/post/123`
echo base_url('blog/post/123', '');
```

`site_url()`과 달리 이미지나 스타일시트와 같은 파일에 대한 문자열을 제공할 수 있으므로 유용합니다. 예:

```php
<?php

echo base_url('images/icons/edit.png');
```

이는 다음과 같은 결과를 반환합니다: **http://example.com/images/icons/edit.png**

#### current_url([$returnObject = false[, $request = null]]) {: #current_urlreturnobject-false-request-null }

- **매개변수**  
    - **$returnObject** `boolean` 문자열 대신 URI 인스턴스를 반환하려면 true.
    - **$request** `IncomingRequest|null` 경로 감지에 사용할 대체 요청. 테스트에 유용합니다.

- **반환값**: 현재 URL

- **반환 타입**: `string|\CodeIgniter\HTTP\URI`

현재 보고 있는 페이지의 전체 URL을 반환합니다. 문자열로 반환할 때는 URL의 쿼리 및 프래그먼트 부분이 제거됩니다. URI로 반환할 때는 쿼리 및 프래그먼트 부분이 보존됩니다.

그러나 보안상의 이유로 `Config\App` 설정을 기반으로 생성되며, 브라우저 URL과 일치하도록 의도되지 않습니다.

v4.3.0부터 `Config\App::$allowedHostnames`를 설정하면 현재 URL이 일치할 때 해당 호스트명이 설정된 URL을 반환합니다.

!!! note "참고"
    `current_url()`을 호출하는 것은 다음과 동일합니다:

    ```php
    site_url(uri_string());
    ```

!!! important "중요"
    v4.1.2 이전에는 이 함수에 `Config\App::$indexPage` 설정을 무시하는 버그가 있었습니다.

#### previous_url([$returnObject = false]) {: #previous_urlreturnobject-false }

- **매개변수**  
    - **$returnObject** `boolean` 문자열 대신 URI 인스턴스를 반환하려면 true.

- **반환값**: 사용자가 이전에 방문한 URL

- **반환 타입**: `string|\CodeIgniter\HTTP\URI`

사용자가 이전에 방문한 페이지의 전체 URL(세그먼트 포함)을 반환합니다.

!!! note "참고"
    `HTTP_REFERER` 시스템 변수를 무작정 신뢰하는 보안 문제로 인해, 세션을 사용할 수 있는 경우 CodeIgniter는 이전에 방문한 페이지를 세션에 저장합니다. 이를 통해 항상 알려진 신뢰할 수 있는 출처를 사용할 수 있습니다. 세션이 로드되지 않았거나 사용할 수 없는 경우 정제된 버전의 `HTTP_REFERER`가 사용됩니다.

#### uri_string() {: #uri_string }

- **반환값**: URI 문자열
- **반환 타입**: `string`

baseURL을 기준으로 한 현재 URL의 경로 부분을 반환합니다.

예를 들어 baseURL이 **http://some-site.com/**이고 현재 URL이 다음과 같을 때:

```
http://some-site.com/blog/comments/123
```

함수는 다음을 반환합니다:

```
blog/comments/123
```

baseURL이 **http://some-site.com/subfolder/**이고 현재 URL이 다음과 같을 때:

```
http://some-site.com/subfolder/blog/comments/123
```

함수는 다음을 반환합니다:

```
blog/comments/123
```

!!! note "참고"
    이전 버전에서는 `$relative = false` 매개변수가 정의되어 있었습니다. 그러나 버그로 인해 이 함수는 항상 baseURL을 기준으로 한 경로를 반환했습니다. v4.3.2부터 해당 매개변수가 제거되었습니다.

!!! note "참고"
    이전 버전에서는 baseURL로 이동할 때 이 함수가 `/`를 반환했습니다. v4.3.2부터 버그가 수정되어 빈 문자열(`''`)을 반환합니다.

#### index_page([$altConfig = null]) {: #index_pagealtconfig-null }

- **매개변수**  
    - \Config\App `$altConfig` 사용할 대체 설정

- **반환값**: `indexPage` 값

- **반환 타입**: `string`

설정 파일에 지정된 사이트의 **indexPage**를 반환합니다. 예:

```php
<?php

echo index_page();
```

`site_url()`과 마찬가지로 대체 설정을 지정할 수 있습니다. 다른 설정 기본 설정을 포함하는 다른 사이트의 URL을 생성하는 경우 대체 설정이 유용할 수 있습니다. 프레임워크 자체의 단위 테스트에 사용합니다.

#### anchor([$uri = ''[, $title = ''[, $attributes = ''[, $altConfig = null]]]]) {: #anchoruri-title-attributes-altconfig-null }

- **매개변수**  
    - **$uri** `array|string` URI 문자열 또는 URI 세그먼트 배열
    - **$title** `string` 앵커 제목
    - **$attributes** `array|object|string` HTML 속성
    - \Config\App|null `$altConfig` 사용할 대체 설정

- **반환값**: HTML 하이퍼링크(앵커 태그)

- **반환 타입**: `string`

로컬 사이트 URL을 기반으로 표준 HTML 앵커 링크를 생성합니다.

첫 번째 매개변수는 URL에 추가할 세그먼트를 포함할 수 있습니다. 위의 `site_url()` 함수와 마찬가지로 세그먼트는 문자열 또는 배열이 될 수 있습니다.

!!! note "참고"
    애플리케이션 내부 링크를 만들 때는 기본 URL(`http://...`)을 포함하지 마십시오. 설정 파일에 지정된 정보에서 자동으로 추가됩니다. URL에 추가할 URI 세그먼트만 포함하십시오.

두 번째 매개변수는 링크에 표시할 텍스트입니다. 비워두면 URL이 사용됩니다.

세 번째 매개변수는 링크에 추가할 속성 목록을 포함할 수 있습니다. 속성은 단순 문자열 또는 연관 배열이 될 수 있습니다.

다음은 몇 가지 예입니다:

```php
<?php

echo anchor('news/local/123', 'My News', 'title="News title"');
// Prints: <a href="http://example.com/index.php/news/local/123" title="News title">My News</a>

echo anchor('news/local/123', 'My News', ['title' => 'The best news!']);
// Prints: <a href="http://example.com/index.php/news/local/123" title="The best news!">My News</a>

echo anchor('', 'Click here');
// Prints: <a href="http://example.com/index.php">Click here</a>
```

위와 마찬가지로 대체 설정을 지정할 수 있습니다. 다른 설정 기본 설정을 포함하는 다른 사이트의 링크를 생성하는 경우 대체 설정이 유용할 수 있습니다. 프레임워크 자체의 단위 테스트에 사용합니다.

!!! note "참고"
    앵커 함수에 전달된 속성은 XSS 공격으로부터 보호하기 위해 자동으로 이스케이프됩니다. v4.7.7부터는 URL도 이스케이프되므로 이미 HTML 이스케이프된 URL을 전달하지 마세요. 제목(title)은 이스케이프되지 않습니다.

#### anchor_popup([$uri = ''[, $title = ''[, $attributes = false[, $altConfig = null]]]]) {: #anchor_popupuri-title-attributes-false-altconfig-null }

- **매개변수**  
    - **$uri** `string` URI 문자열
    - **$title** `string` 앵커 제목
    - **$attributes** `array|false|object|string` HTML 속성
    - \Config\App `$altConfig` 사용할 대체 설정

- **반환값**: 팝업 하이퍼링크

- **반환 타입**: `string`

`anchor()` 함수와 거의 동일하지만 URL을 새 창에서 엽니다. 세 번째 매개변수에 JavaScript 창 속성을 지정하여 창이 열리는 방식을 제어할 수 있습니다. 세 번째 매개변수가 설정되지 않으면 브라우저 설정에 따라 새 창이 열립니다.

다음은 속성을 사용한 예입니다:

```php
<?php

$atts = [
    'width'       => 800,
    'height'      => 600,
    'scrollbars'  => 'yes',
    'status'      => 'yes',
    'resizable'   => 'yes',
    'screenx'     => 0,
    'screeny'     => 0,
    'window_name' => '_blank',
];

echo anchor_popup('news/local/123', 'Click Me!', $atts);
```

위와 마찬가지로 대체 설정을 지정할 수 있습니다. 다른 설정 기본 설정을 포함하는 다른 사이트의 링크를 생성하는 경우 대체 설정이 유용할 수 있습니다. 프레임워크 자체의 단위 테스트에 사용합니다.

!!! note "참고"
    위 속성은 함수의 기본값이므로 필요한 것과 다른 것만 설정하면 됩니다. 함수가 모든 기본값을 사용하게 하려면 세 번째 매개변수로 빈 배열을 전달하면 됩니다:

    ```php
    <?php

    echo anchor_popup('news/local/123', 'Click Me!', []);
    ```

!!! note "참고"
    **window_name**은 실제 속성이 아니라 창 이름 또는 창 대상을 받는 JavaScript [window.open()](https://www.w3schools.com/jsref/met_win_open.asp) 메서드의 인수입니다.

!!! note "참고"
    위에 나열된 속성 이외의 다른 속성은 앵커 태그의 HTML 속성으로 파싱됩니다.

!!! note "참고"
    anchor_popup 함수에 전달된 속성은 XSS 공격으로부터 보호하기 위해 자동으로 이스케이프됩니다.

#### mailto($email[, $title = ''[, $attributes = '']]) {: #mailtoemail-title-attributes }

- **매개변수**  
    - **$email** `string` 이메일 주소
    - **$title** `string` 앵커 제목
    - **$attributes** `array|object|string` HTML 속성

- **반환값**: "mail to" 하이퍼링크

- **반환 타입**: `string`

표준 HTML 이메일 링크를 생성합니다. 사용 예:

```php
<?php

echo mailto('me@my-site.com', 'Click Here to Contact Me');
```

위의 `anchor()` 함수와 마찬가지로 세 번째 매개변수를 사용하여 속성을 설정할 수 있습니다:

```php
<?php

$attributes = ['title' => 'Mail me'];
echo mailto('me@my-site.com', 'Contact Me', $attributes);
```

!!! note "참고"
    mailto 함수에 전달된 속성은 XSS 공격으로부터 보호하기 위해 자동으로 이스케이프됩니다. v4.7.7부터는 이메일 주소도 이스케이프됩니다. 제목(title)은 이스케이프되지 않습니다.

#### safe_mailto($email[, $title = ''[, $attributes = '']]) {: #safe_mailtoemail-title-attributes }

- **매개변수**  
    - **$email** `string` 이메일 주소
    - **$title** `string` 앵커 제목
    - **$attributes** `array|object|string` HTML 속성

- **반환값**: 스팸 방지 "mail to" 하이퍼링크

- **반환 타입**: `string`

`mailto()` 함수와 동일하지만 스팸 봇에 의해 이메일 주소가 수집되는 것을 방지하기 위해 JavaScript로 작성된 서수 숫자를 사용하여 *mailto* 태그의 난독화된 버전을 작성합니다.

!!! note "참고"
    배열로 전달된 속성 값은 인코딩되며, 유효한 HTML 속성 이름이 아닌 배열 키는 건너뜁니다. 문자열로 전달된 속성은 그대로 삽입되므로 여기에 사용자 입력을 넣지 마세요.

#### auto_link($str[, $type = 'both'[, $popup = false]]) {: #auto_linkstr-type-both-popup-false }

- **매개변수**  
    - **$str** `string` 입력 문자열
    - **$type** `string` 링크 유형(`'email'`, `'url'` 또는 `'both'`)
    - **$popup** `bool` 팝업 링크 생성 여부

- **반환값**: 링크로 변환된 문자열

- **반환 타입**: `string`

문자열에 포함된 URL과 이메일 주소를 자동으로 링크로 변환합니다. 예:

```php
<?php

$string = auto_link($string);
```

두 번째 매개변수는 URL과 이메일이 모두 변환될지 아니면 둘 중 하나만 변환될지를 결정합니다. 매개변수를 지정하지 않으면 기본적으로 둘 다 변환됩니다. 이메일 링크는 위에 표시된 것처럼 `safe_mailto()`로 인코딩됩니다.

URL만 변환합니다:

```php
<?php

$string = auto_link($string, 'url');
```

이메일 주소만 변환합니다:

```php
<?php

$string = auto_link($string, 'email');
```

세 번째 매개변수는 링크를 새 창에서 표시할지 여부를 결정합니다. 값은 true 또는 false(불리언)가 될 수 있습니다:

```php
<?php

$string = auto_link($string, 'both', true);
```

!!! note "참고"
    URL은 `www.`로 시작하거나 `://`가 뒤따르는 URI 스킴(예: `https://` 또는 `ftp://`)으로 시작해야 합니다. `://`만 있는 경우는 인식되지 않습니다. 보안상의 이유로 `javascript`, `vbscript`, `data` 스킴은 대소문자와 관계없이 링크로 변환되지 않습니다.

일치한 URL은 링크 대상과 표시되는 텍스트 모두에서 HTML 이스케이프됩니다. 기존 HTML 엔터티는 유지되지만, URL 끝부분의 이스케이프된 따옴표와 꺾쇠괄호는 링크에 포함되지 않습니다. HTML 태그나 주석 안에 있는 URL과 이메일 주소는 `<https://example.com>`처럼 꺾쇠괄호로 감싸진 경우를 제외하고는 변환되지 않고 그대로 유지됩니다. 이는 닫히지 않은 태그와 주석에도 적용됩니다. 즉, 문자, `/`, `!`, `?`가 뒤따르지만 닫는 `>`가 없는 `<`는 이후 텍스트를 그대로 둡니다. 생성된 링크는 이메일 주소에 대해 다시 처리되지 않습니다.

!!! warning "경고"
    이 함수는 HTML을 정제(sanitize)하지 않습니다. 신뢰할 수 없는 텍스트는 [esc()](../general/common_functions.md)로 이스케이프한 **후에** `auto_link()`에 전달하세요:

    ```php
    echo auto_link(esc($userText));
    ```

#### url_title($str[, $separator = '-'[, $lowercase = false]]) {: #url_titlestr-separator-lowercase-false }

- **매개변수**  
    - **$str** `string` 입력 문자열
    - **$separator** `string` 단어 구분자(일반적으로 `'-'` 또는 `'_'`)
    - **$lowercase** `bool` 출력 문자열을 소문자로 변환할지 여부

- **반환값**: URL 형식의 문자열

- **반환 타입**: `string`

문자열을 입력으로 받아 사람이 읽기 쉬운 URL 문자열을 생성합니다. 예를 들어 블로그에서 항목의 제목을 URL에 사용하려는 경우에 유용합니다. 예:

```php
<?php

$title     = "What's wrong with CSS?";
$url_title = url_title($title);
// Produces: Whats-wrong-with-CSS
```

두 번째 매개변수는 단어 구분자를 결정합니다. 기본적으로 대시가 사용됩니다. 권장 옵션은 `-`(대시) 또는 `_`(밑줄)입니다.

예:

```php
<?php

$title     = "What's wrong with CSS?";
$url_title = url_title($title, '_');
// Produces: Whats_wrong_with_CSS
```

세 번째 매개변수는 소문자를 강제할지 여부를 결정합니다. 기본적으로 강제하지 않습니다. 옵션은 불리언 true/false입니다.

예:

```php
<?php

$title     = "What's wrong with CSS?";
$url_title = url_title($title, '-', true);
// Produces: whats-wrong-with-css
```

#### mb_url_title($str[, $separator = '-'[, $lowercase = false]]) {: #mb_url_titlestr-separator-lowercase-false }

- **매개변수**  
    - **$str** `string` 입력 문자열
    - **$separator** `string` 단어 구분자(일반적으로 `'-'` 또는 `'_'`)
    - **$lowercase** `bool` 출력 문자열을 소문자로 변환할지 여부

- **반환값**: URL 형식의 문자열

- **반환 타입**: `string`

이 함수는 `url_title()`과 동일하게 작동하지만 모든 악센트 문자를 자동으로 변환합니다.

#### parse_subdomain([$host = null]) {: #parse_subdomainhost-null }

- **매개변수**  
    - **$host** `string|null` 파싱할 호스트명. null이면 현재 요청의 호스트를 사용합니다.

- **반환값**: 서브도메인, 없는 경우 빈 문자열.

- **반환 타입**: `string`

주어진 호스트명에서 서브도메인을 파싱합니다.

다음은 몇 가지 예입니다:

```php
<?php

// Outputs "blog"
echo parse_subdomain('blog.example.com');

// Outputs an empty string
echo parse_subdomain('example.com');
echo parse_subdomain('example.co.uk');

// Outputs "shop" - correctly handles two-part TLDs
echo parse_subdomain('shop.example.co.uk');

// Outputs "shop.old"
echo parse_subdomain('shop.old.example.co.uk');
```

`Config\Hostnames::TWO_PART_TLDS` 배열에 추가하여 알려진 두 부분으로 구성된 TLD 목록을 사용자 정의할 수 있습니다.

#### prep_url([$str = ''[, $secure = false]]) {: #prep_urlstr-secure-false }

- **매개변수**  
    - **$str** `string` URL 문자열
    - **$secure** `boolean` `https://`를 사용하려면 true

- **반환값**: 프로토콜 접두사가 붙은 URL 문자열

- **반환 타입**: `string`

URL에 프로토콜 접두사가 없는 경우 `http://` 또는 `https://`를 추가합니다.

URL 문자열을 다음과 같이 함수에 전달합니다:

```php
<?php

$url = prep_url('example.com');
```

#### url_to($controller[, ...$args]) {: #url_tocontroller-args }

- **매개변수**  
    - **$controller** `string` 라우트 이름 또는 `Controller::method`
    - int|string ...`$args` 라우트에 전달할 하나 이상의 매개변수. 마지막 매개변수를 사용하면 로케일을 설정할 수 있습니다.

- **반환값**: 절대 URL

- **반환 타입**: `string`

!!! note "참고"
    이 함수를 사용하려면 컨트롤러/메서드에 **app/Config/Routes.php**에 라우트가 정의되어 있어야 합니다.

앱의 컨트롤러 메서드에 대한 절대 URL을 구성합니다. 예:

```php
<?php

// The route is defined as:
$routes->get('/', 'Home::index');

?>

<a href="<?= url_to('Home::index') ?>">Home</a>
<!-- Result: 'http://example.com/' -->
```

라우트에 인수를 추가할 수도 있습니다. 다음은 예입니다:

```php
<?php

// The route is defined as:
$routes->get('pages/(:segment)', 'Page::index/$1');

?>

<a href="<?= url_to('Page::index', 'home') ?>">Home</a>
<!-- Result: 'http://example.com/pages/home' -->
```

뷰에 링크를 추가한 후에도 라우트를 변경할 수 있으므로 유용합니다.

v4.3.0부터 라우트에서 `{locale}`을 사용할 때 마지막 매개변수로 선택적으로 로케일 값을 지정할 수 있습니다.

```php
<?php

// The route is defined as:
$routes->add(
    '{locale}/users/(:num)/gallery/(:num)',
    'Galleries::showUserGallery/$1/$2',
    ['as' => 'user_gallery'],
);

?>

<a href="<?= url_to('user_gallery', 15, 12, 'en') ?>">View Gallery</a>
<!-- Result: 'http://example.com/en/users/15/gallery/12' -->
```

자세한 내용은 [리버스 라우팅(Reverse Routing)](../incoming/routing.md#reverse-routing)과 [명명된 라우트(Named Routes)](../incoming/routing.md#named-routes)를 참조하십시오.

#### url_is($path) {: #url_ispath }

- **매개변수**  
    - **$path** `string` 현재 URI 경로와 비교할 baseURL 기준의 URL 경로.

- **반환 타입**: `boolean`

현재 URL의 경로를 주어진 경로와 비교하여 일치하는지 확인합니다. 예:

```php
<?php

if (url_is('admin')) {
    // ...
}
```

이는 **http://example.com/admin**과 일치합니다. baseURL이 `http://example.com/subdir/`이면 **http://example.com/subdir/admin**과 일치합니다.

URL에서 다른 적용 가능한 문자를 일치시키려면 `*` 와일드카드를 사용할 수 있습니다:

```php
<?php

if (url_is('admin*')) {
    // ...
}
```

이는 다음 중 하나와 일치합니다:

- /admin
- /admin/
- /admin/users
- /admin/users/schools/classmates/...
