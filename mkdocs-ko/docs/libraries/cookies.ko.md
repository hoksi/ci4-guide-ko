# 쿠키 {: #cookies }

**HTTP 쿠키**(웹 쿠키, 브라우저 쿠키)는 서버가 사용자의 웹 브라우저로 전송하는 작은 데이터 조각입니다. 브라우저는 이를 저장했다가 이후 동일한 서버에 요청을 보낼 때 함께 전송할 수 있습니다. 일반적으로 두 요청이 동일한 브라우저에서 왔는지 확인하는 데 사용되며, 예를 들어 사용자의 로그인 상태를 유지하는 데 쓰입니다. 상태가 없는 HTTP 프로토콜에서 상태 정보를 기억하는 역할을 합니다.

쿠키는 주로 세 가지 목적으로 사용됩니다:

- **세션 관리**: 로그인, 장바구니, 게임 점수 등 서버가 기억해야 하는 모든 정보
- **개인화**: 사용자 환경 설정, 테마 및 기타 설정
- **추적**: 사용자 행동 기록 및 분석

브라우저에 쿠키를 효율적으로 전송할 수 있도록 CodeIgniter는 쿠키 상호 작용을 추상화한 `CodeIgniter\Cookie\Cookie` 클래스를 제공합니다.

## 쿠키 생성 {: #creating-cookies }

현재 새로운 `Cookie` 값 객체를 생성하는 방법은 네 가지가 있습니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use DateTime;

// 생성자를 사용하는 방법
$cookie = new Cookie(
    'remember_token',
    'f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6',
    [
        'expires'  => new DateTime('+2 hours'),
        'prefix'   => '__Secure-',
        'path'     => '/',
        'domain'   => '',
        'secure'   => true,
        'httponly' => true,
        'raw'      => false,
        'samesite' => Cookie::SAMESITE_LAX,
    ],
);

// Set-Cookie 헤더 문자열을 제공하는 방법
$cookie = Cookie::fromHeaderString(
    'remember_token=f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6; Path=/; Secure; HttpOnly; SameSite=Lax',
    false, // raw
);

// 플루언트 빌더 인터페이스를 사용하는 방법
$cookie = (new Cookie('remember_token'))
    ->withValue('f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6')
    ->withPrefix('__Secure-')
    ->withExpires(new DateTime('+2 hours'))
    ->withPath('/')
    ->withDomain('')
    ->withSecure(true)
    ->withHTTPOnly(true)
    ->withSameSite(Cookie::SAMESITE_LAX);

// 내부적으로 `new Cookie()`를 호출하는 전역 함수 `cookie`를 사용하는 방법
$cookie = cookie('remember_token', 'f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6');
```

`Cookie` 객체를 생성할 때 `name` 속성만 필수입니다. 나머지는 모두 선택 사항입니다. 선택적 속성을 수정하지 않으면 `Cookie` 클래스에 저장된 기본값으로 채워집니다.

### 기본값 재정의 {: #overriding-defaults }

클래스에 현재 저장된 기본값을 재정의하려면 `Config\Cookie` 인스턴스나 기본값 배열을 정적 메서드 `Cookie::setDefaults()`에 전달하면 됩니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use Config\Cookie as CookieConfig;

// Cookie 클래스를 생성하기 전에 Config\Cookie 인스턴스를 전달
Cookie::setDefaults(config(CookieConfig::class));
$cookie = new Cookie('login_token');

// 기본값 배열을 전달
$myDefaults = [
    'expires'  => 0,
    'samesite' => Cookie::SAMESITE_STRICT,
];
Cookie::setDefaults($myDefaults);
$cookie = new Cookie('login_token');
```

`Config\Cookie` 인스턴스나 배열을 `Cookie::setDefaults()`에 전달하면 기본값이 덮어써지며, 새로운 기본값이 전달될 때까지 유지됩니다.

#### 일시적으로 기본값 변경 {: #changing-defaults-for-a-limited-time }

이러한 동작을 원하지 않고 일시적으로만 기본값을 변경하려면 `Cookie::setDefaults()`의 반환값(이전 기본값 배열)을 활용할 수 있습니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use Config\Cookie as CookieConfig;

$oldDefaults = Cookie::setDefaults(config(CookieConfig::class));
$cookie      = new Cookie('my_token', 'muffins');

// 이전 기본값으로 되돌리기
Cookie::setDefaults($oldDefaults);
```

## 쿠키 속성 접근 {: #accessing-cookies-attributes }

인스턴스를 생성한 후에는 getter 메서드를 사용하여 `Cookie`의 속성에 쉽게 접근할 수 있습니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use DateTime;
use DateTimeZone;

$cookie = new Cookie(
    'remember_token',
    'f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6',
    [
        'expires'  => new DateTime('2025-02-14 00:00:00', new DateTimeZone('UTC')),
        'prefix'   => '__Secure-',
        'path'     => '/',
        'domain'   => '',
        'secure'   => true,
        'httponly' => true,
        'raw'      => false,
        'samesite' => Cookie::SAMESITE_LAX,
    ],
);

$cookie->getName();             // 'remember_token'
$cookie->getPrefix();           // '__Secure-'
$cookie->getPrefixedName();     // '__Secure-remember_token'
$cookie->getExpiresTimestamp(); // UNIX 타임스탬프
$cookie->getExpiresString();    // 'Fri, 14 Feb 2025 00:00:00 GMT'
$cookie->isExpired();           // false
$cookie->getMaxAge();           // time()에서 expires까지의 차이
$cookie->isRaw();               // false
$cookie->isSecure();            // true
$cookie->getPath();             // '/'
$cookie->getDomain();           // ''
$cookie->isHTTPOnly();          // true
$cookie->getSameSite();         // 'Lax'

// 추가 getter
$cookie->getId(); // '__Secure-remember_token;;/'

// PHP 7.3 이상에서 `setcookie()`의 대체 시그니처를 사용할 때
// `getOptions()` 메서드를 사용하면 $options 매개변수를
// 쉽게 제공할 수 있습니다
$cookie->getOptions();
```

## 불변 쿠키 {: #immutable-cookies }

새로운 `Cookie` 인스턴스는 HTTP 쿠키의 불변 값 객체 표현입니다. 불변이기 때문에 인스턴스의 속성을 수정해도 원본 인스턴스에는 영향을 주지 않습니다. 수정은 **항상** 새로운 인스턴스를 반환합니다. 이를 사용하려면 새로운 인스턴스를 저장해야 합니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;

$cookie = new Cookie('login_token', 'admin');
$cookie->getName(); // 'login_token'

$cookie->withName('remember_token');
$cookie->getName(); // 'login_token'

$new = $cookie->withName('remember_token');
$new->getName(); // 'remember_token'
```

## 쿠키 속성 유효성 검사 {: #validating-a-cookies-attributes }

HTTP 쿠키는 브라우저에서 수락되기 위해 따라야 하는 여러 사양에 의해 규제됩니다. 따라서 `Cookie`의 특정 속성을 생성하거나 수정할 때 사양을 준수하는지 확인하기 위해 유효성 검사가 수행됩니다.

위반 사항이 발견되면 `CookieException`이 발생합니다.

### 이름 속성 유효성 검사 {: #validating-the-name-attribute }

쿠키 이름은 다음을 제외한 모든 US-ASCII 문자를 사용할 수 있습니다:

- 제어 문자;
- 공백 또는 탭;
- `( ) < > @ , ; : \ " / [ ] ? = { }`와 같은 구분 문자

`$raw` 매개변수를 `true`로 설정하면 이 유효성 검사가 엄격하게 수행됩니다. PHP의 [setcookie()](https://www.php.net/manual/en/function.setcookie.php)와 [setrawcookie()](https://www.php.net/manual/en/function.setrawcookie.php)는 유효하지 않은 이름의 쿠키를 거부하기 때문입니다. 또한 쿠키 이름은 빈 문자열이 될 수 없습니다.

### Value 속성 유효성 검사 {: #validating-the-value-attribute }

`$raw` 매개변수를 `true`로 설정하면 쿠키 값도 유효성 검사를 받습니다. [setrawcookie()](https://www.php.net/manual/en/function.setrawcookie.php)가 거부하므로, 제어 문자·공백·탭·구분 문자(`, ;`)를 포함할 수 없습니다.

### Path 속성 유효성 검사 {: #validating-the-path-attribute }

쿠키 path는 [setcookie()](https://www.php.net/manual/en/function.setcookie.php)와 [setrawcookie()](https://www.php.net/manual/en/function.setrawcookie.php)가 거부하므로, 제어 문자·공백·탭·구분 문자(`, ;`)를 포함할 수 없습니다.

### Domain 속성 유효성 검사 {: #validating-the-domain-attribute }

쿠키 domain은 [setcookie()](https://www.php.net/manual/en/function.setcookie.php)와 [setrawcookie()](https://www.php.net/manual/en/function.setrawcookie.php)가 거부하므로, 제어 문자·공백·탭·구분 문자(`, ;`)를 포함할 수 없습니다.

### 접두사 속성 유효성 검사 {: #validating-the-prefix-attribute }

쿠키 prefix는 [setcookie()](https://www.php.net/manual/en/function.setcookie.php)와 [setrawcookie()](https://www.php.net/manual/en/function.setrawcookie.php)가 거부하므로, 제어 문자·공백·탭·구분 문자(`= , ; \t \r \n \v \f \0`)를 포함할 수 없습니다.

`__Secure-` 접두사를 사용할 때는 쿠키의 `$secure` 플래그를 `true`로 설정해야 합니다. `__Host-` 접두사를 사용할 경우 쿠키는 다음 조건을 충족해야 합니다:

- `$secure` 플래그가 `true`로 설정되어 있어야 함
- `$domain`이 비어 있어야 함
- `$path`가 `/`이어야 함

### SameSite 속성 유효성 검사 {: #validating-the-samesite-attribute }

SameSite 속성은 세 가지 값을 허용합니다:

- **Lax**: 일반적인 크로스 사이트 서브요청(예: 제3자 사이트에 이미지나 프레임을 로드하는 경우)에는 쿠키가 전송되지 않지만, 사용자가 원본 사이트로 이동할 때(*즉* 링크를 따라갈 때)는 전송됩니다.
- **Strict**: 쿠키는 퍼스트 파티 컨텍스트에서만 전송되며, 제3자 웹사이트에서 시작된 요청과 함께 전송되지 않습니다.
- **None**: 쿠키는 모든 컨텍스트에서 전송됩니다. *즉* 퍼스트 파티 요청과 크로스 오리진 요청 모두에 대한 응답에서 전송됩니다.

그러나 CodeIgniter는 SameSite 속성을 빈 문자열로 설정할 수 있도록 허용합니다. 빈 문자열이 제공되면 `Cookie` 클래스에 저장된 기본 SameSite 설정이 사용됩니다. 위에서 설명한 대로 `Cookie::setDefaults()`를 사용하여 기본 SameSite를 변경할 수 있습니다.

최근 쿠키 사양이 변경되어 현대 브라우저는 SameSite가 제공되지 않으면 기본값을 부여하도록 요구받고 있습니다. 이 기본값은 `Lax`입니다. SameSite를 빈 문자열로 설정하고 기본 SameSite도 빈 문자열인 경우, 쿠키에 `Lax` 값이 부여됩니다.

SameSite를 `None`으로 설정한 경우 `Secure`도 `true`로 설정되어 있는지 확인해야 합니다.

SameSite 속성을 작성할 때 `Cookie` 클래스는 대소문자를 구분하지 않고 값을 허용합니다. 번거롭지 않도록 클래스의 상수를 활용할 수도 있습니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;

Cookie::SAMESITE_LAX;    // 'Lax'
Cookie::SAMESITE_STRICT; // 'Strict'
Cookie::SAMESITE_NONE;   // 'None'
```

## 쿠키 전송 {: #sending-cookies }

Response 객체의 `CookieStore`에 `Cookie` 객체를 설정하면 프레임워크가 자동으로 쿠키를 전송합니다.

`CodeIgniter\HTTP\Response::setCookie()`를 사용하여 설정합니다:

```php
<?php

use CodeIgniter\Cookie\Cookie;

$response = service('response');

$cookie = new Cookie(
    'remember_token',
    'f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6',
    [
        'max-age' => 3600 * 2, // 2시간 후 만료
    ],
);

$response->setCookie($cookie);
```

`set_cookie()` 헬퍼 함수를 사용할 수도 있습니다:

```php
<?php

use CodeIgniter\Cookie\Cookie;

helper('cookie');

$cookie = new Cookie(
    'remember_token',
    'f699c7fd18a8e082d0228932f3acd40e1ef5ef92efcedda32842a211d62f0aa6',
    [
        'max-age' => 3600 * 2, // 2시간 후 만료
    ],
);

set_cookie($cookie);
```

## 쿠키 저장소 사용 {: #using-the-cookie-store }

!!! note "참고"
    일반적으로 CookieStore를 직접 사용할 필요는 없습니다.

`CookieStore` 클래스는 `Cookie` 객체의 불변 컬렉션을 나타냅니다.

### Response에서 저장소 가져오기 {: #getting-the-store-from-response }

`CookieStore` 인스턴스는 현재 `Response` 객체에서 접근할 수 있습니다.

```php
<?php

$cookieStore = service('response')->getCookieStore();
```

### CookieStore 생성 {: #creating-cookiestore }

CodeIgniter는 `CookieStore`의 새 인스턴스를 생성하는 세 가지 다른 방법을 제공합니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use CodeIgniter\Cookie\CookieStore;

// 생성자에 `Cookie` 객체 배열을 전달
$store = new CookieStore([
    new Cookie('login_token'),
    new Cookie('remember_token'),
]);

// `Set-Cookie` 헤더 문자열 배열을 전달
$store = CookieStore::fromCookieHeaders([
    'remember_token=me; Path=/; SameSite=Lax',
    'login_token=admin; Path=/; SameSite=Lax',
]);

// 전역 `cookies` 함수를 사용
$store = cookies([new Cookie('login_token')], false);

// 현재 `Response` 객체에 저장된 `CookieStore` 인스턴스를 가져옴
$store = cookies();
```

!!! note "참고"
    전역 `cookies()` 함수를 사용할 때, 전달된 `Cookie` 배열은 두 번째 인수인 `$getGlobal`이 `false`로 설정된 경우에만 고려됩니다.

### 저장소의 쿠키 확인 {: #checking-cookies-in-store }

`CookieStore` 인스턴스에 `Cookie` 객체가 존재하는지 확인하려면 여러 방법을 사용할 수 있습니다:

```php
<?php

use CodeIgniter\Cookie\Cookie;
use CodeIgniter\Cookie\CookieStore;

// 현재 쿠키 컬렉션에 쿠키가 있는지 확인
$store = new CookieStore([
    new Cookie('login_token'),
    new Cookie('remember_token'),
]);
$store->has('login_token');

// 현재 Response의 쿠키 컬렉션에 쿠키가 있는지 확인
cookies()->has('login_token');
service('response')->hasCookie('remember_token');

// 쿠키 헬퍼를 사용하여 현재 Response를 확인
// v4.1.1 이하에서는 사용할 수 없음
helper('cookie');
has_cookie('login_token');
```

### 저장소의 쿠키 가져오기 {: #getting-cookies-in-store }

쿠키 컬렉션에서 `Cookie` 인스턴스를 가져오는 것은 매우 간단합니다:

```php
<?php

use CodeIgniter\Cookie\Cookie;
use CodeIgniter\Cookie\CookieStore;
use Config\Services;

// 현재 쿠키 컬렉션에서 쿠키 가져오기
$store = new CookieStore([
    new Cookie('login_token'),
    new Cookie('remember_token'),
]);
$store->get('login_token');

// 현재 Response의 쿠키 컬렉션에서 쿠키 가져오기
cookies()->get('login_token');
service('response')->getCookie('remember_token');

// 쿠키 헬퍼를 사용하여 Response의 쿠키 컬렉션에서 쿠키 가져오기
helper('cookie');
get_cookie('remember_token');
```

`CookieStore`에서 `Cookie` 인스턴스를 직접 가져올 때 유효하지 않은 이름은 `CookieException`을 발생시킵니다.

```php
<?php

// CookieException 발생
$store->get('unknown_cookie');
```

현재 `Response`의 쿠키 컬렉션에서 `Cookie` 인스턴스를 가져올 때 유효하지 않은 이름은 단순히 `null`을 반환합니다.

```php
<?php

cookies()->get('unknown_cookie'); // null
```

`Response`에서 쿠키를 가져올 때 인수를 제공하지 않으면 저장소의 모든 `Cookie` 객체가 반환됩니다.

```php
<?php

cookies()->display(); // Cookie 객체의 배열

// 또는 Response에서도 가능
service('response')->getCookies();
```

!!! note "참고"
    헬퍼 함수 `get_cookie()`는 `Response`가 아닌 현재 `Request` 객체에서 쿠키를 가져옵니다. 이 함수는 `$_COOKIE` 배열에서 해당 쿠키가 설정되어 있는지 확인하고 즉시 가져옵니다.

### 저장소에서 쿠키 추가/제거 {: #addingremoving-cookies-in-store }

앞서 언급했듯이 `CookieStore` 객체는 불변입니다. 수정된 인스턴스를 사용하려면 저장해야 합니다. 원본 인스턴스는 변경되지 않습니다.

```php
<?php

use CodeIgniter\Cookie\Cookie;
use CodeIgniter\Cookie\CookieStore;

$store = new CookieStore([
    new Cookie('login_token'),
    new Cookie('remember_token'),
]);

// 새로운 Cookie 인스턴스 추가
$new = $store->put(new Cookie('admin_token', 'yes'));

// Cookie 인스턴스 제거
$new = $store->remove('login_token');
```

!!! note "참고"
    저장소에서 쿠키를 제거하는 것은 브라우저에서 쿠키를 삭제하는 것이 **아닙니다**. 브라우저에서 쿠키를 삭제하려면 동일한 이름으로 빈 값의 쿠키를 저장소에 추가해야 합니다.

현재 `Response` 객체의 저장소에 있는 쿠키와 상호 작용할 때는 쿠키 컬렉션의 불변 특성을 걱정하지 않고 안전하게 쿠키를 추가하거나 삭제할 수 있습니다. `Response` 객체가 인스턴스를 수정된 인스턴스로 교체해 줍니다.

```php
<?php

service('response')->setCookie('admin_token', 'yes');
service('response')->deleteCookie('login_token');

// 쿠키 헬퍼를 사용하는 방법
helper('cookie');
set_cookie('admin_token', 'yes');
delete_cookie('login_token');
```

### 저장소의 쿠키 디스패치 {: #dispatching-cookies-in-store }

!!! important "중요"
    이 메서드는 버전 4.1.6부터 더 이상 사용되지 않으며 4.6.0에서 제거되었습니다.

대부분의 경우 쿠키를 수동으로 전송할 필요가 없습니다. CodeIgniter가 이를 처리해 줍니다. 그러나 정말로 쿠키를 수동으로 전송해야 한다면 `dispatch` 메서드를 사용할 수 있습니다. 다른 헤더를 전송할 때와 마찬가지로 `headers_sent()`의 값을 확인하여 헤더가 아직 전송되지 않았는지 확인해야 합니다.

## 쿠키 개인화 {: #cookie-personalization }

`Cookie` 클래스 내부에는 쿠키 객체를 원활하게 생성할 수 있도록 적절한 기본값이 설정되어 있습니다. 그러나 **app/Config/Cookie.php** 파일의 `Config\Cookie` 클래스에서 다음 설정을 변경하여 자신만의 설정을 정의할 수도 있습니다.

| 설정 | 옵션/타입 | 기본값 | 설명 |
|----|----|----|----|
| **$prefix** | `string` | `''` | 쿠키 이름 앞에 붙일 접두사. |
| **$expires** | `DateTimeInterface|string|int` | `0` | 만료 타임스탬프. |
| **$path** | `string` | `/` | 쿠키의 경로 속성. |
| **$domain** | `string` | `''` | 쿠키의 도메인 속성. |
| **$secure** | `true`/`false` | `false` | 보안 HTTPS를 통해 전송할지 여부. |
| **$httponly** | `true`/`false` | `true` | JavaScript로 접근할 수 없는지 여부. |
| **$samesite** | `Lax`/`None`/`Strict` | `Lax` | SameSite 속성. |
| **$raw** | `true`/`false` | `false` | `setrawcookie()`를 사용하여 전송할지 여부. |

런타임에는 `Cookie::setDefaults()` 메서드를 사용하여 새 기본값을 수동으로 지정할 수 있습니다.

## 클래스 레퍼런스 {: #class-reference }

## CodeIgniter\Cookie {: #codeignitercookie }

### Cookie {: #cookie }

#### setDefaults([$config = []]) {: #setdefaultsconfig }

- **매개변수**  
    - \Config\Cookie|array `$config` 설정 배열 또는 인스턴스

- **반환 타입**: `array<string, mixed>`

- **반환값**: 이전 기본값

`Config\Cookie` 설정 또는 배열에서 값을 주입하여 Cookie 인스턴스의 기본 속성을 설정합니다.

#### fromHeaderString(string $header[, bool $raw = false]) {: #fromheaderstringstring-header-bool-raw-false }

- **매개변수**  
    - **$header** `string` `Set-Cookie` 헤더 문자열
    - **$raw** `bool` 이 쿠키가 URL 인코딩 없이 `setrawcookie()`를 통해 전송될지 여부

- **반환 타입**: `Cookie`

- **반환값**: `Cookie` 인스턴스

- **예외**: `CookieException`

`Set-Cookie` 헤더에서 새로운 Cookie 인스턴스를 생성합니다.

#### \__construct(string $name[, string $value = ''[, array $options = []]]) {: #__constructstring-name-string-value-array-options }

- **매개변수**  
    - **$name** `string` 쿠키 이름
    - **$value** `string` 쿠키 값
    - **$options** `array` 쿠키 옵션

- **반환 타입**: `Cookie`

- **반환값**: `Cookie` 인스턴스

- **예외**: `CookieException`

새로운 Cookie 인스턴스를 생성합니다.

#### getId() {: #getid }

- **반환 타입**: `string`
- **반환값**: 쿠키 컬렉션에서 인덱싱에 사용되는 ID.

#### getPrefix(): string {: #getprefix-string }

#### getName(): string {: #getname-string }

#### getPrefixedName(): string {: #getprefixedname-string }

#### getValue(): string {: #getvalue-string }

#### getExpiresTimestamp(): int {: #getexpirestimestamp-int }

#### getExpiresString(): string {: #getexpiresstring-string }

#### isExpired(): bool {: #isexpired-bool }

#### getMaxAge(): int {: #getmaxage-int }

#### getDomain(): string {: #getdomain-string }

#### getPath(): string {: #getpath-string }

#### isSecure(): bool {: #issecure-bool }

#### isHTTPOnly(): bool {: #ishttponly-bool }

#### getSameSite(): string {: #getsamesite-string }

#### isRaw(): bool {: #israw-bool }

#### getOptions(): array {: #getoptions-array }

#### withRaw([bool $raw = true]) {: #withrawbool-raw-true }

- **매개변수**  
    - **$raw** `bool`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

URL 인코딩 옵션을 업데이트한 새로운 Cookie를 생성합니다.

#### withPrefix([string $prefix = '']) {: #withprefixstring-prefix }

- **매개변수**  
    - **$prefix** `string`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 접두사를 가진 Cookie를 생성합니다.

#### withName(string $name) {: #withnamestring-name }

- **매개변수**  
    - **$name** `string`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 이름을 가진 Cookie를 생성합니다.

#### withValue(string $value) {: #withvaluestring-value }

- **매개변수**  
    - **$value** `string`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 값을 가진 Cookie를 생성합니다.

#### withExpires($expires) {: #withexpiresexpires }

- **매개변수**  
    - **$expires** `DateTimeInterface|string|int`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 만료 시간을 가진 Cookie를 생성합니다.

#### withExpired() {: #withexpired }

- **반환 타입**: `Cookie`
- **반환값**: 새로운 `Cookie` 인스턴스

브라우저에서 만료될 새로운 Cookie를 생성합니다.

#### withNeverExpiring() {: #withneverexpiring }

!!! important "중요"
    이 메서드는 버전 4.2.6부터 더 이상 사용되지 않으며 4.6.0에서 제거되었습니다.

- **반환 타입**: `Cookie`
- **반환값**: 새로운 `Cookie` 인스턴스

사실상 만료되지 않는 새로운 Cookie를 생성합니다.

#### withDomain(?string $domain) {: #withdomainstring-domain }

- **매개변수**  
    - **$domain** `string|null`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 도메인을 가진 Cookie를 생성합니다.

#### withPath(?string $path) {: #withpathstring-path }

- **매개변수**  
    - **$path** `string|null`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 경로를 가진 Cookie를 생성합니다.

#### withSecure([bool $secure = true]) {: #withsecurebool-secure-true }

- **매개변수**  
    - **$secure** `bool`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 "Secure" 속성을 가진 Cookie를 생성합니다.

#### withHTTPOnly([bool $httponly = true]) {: #withhttponlybool-httponly-true }

- **매개변수**  
    - **$httponly** `bool`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 "HttpOnly" 속성을 가진 Cookie를 생성합니다.

#### withSameSite(string $samesite) {: #withsamesitestring-samesite }

- **매개변수**  
    - **$samesite** `string`

- **반환 타입**: `Cookie`

- **반환값**: 새로운 `Cookie` 인스턴스

새로운 "SameSite" 속성을 가진 Cookie를 생성합니다.

#### toHeaderString() {: #toheaderstring }

- **반환 타입**: `string`
- **반환값**: 헤더 문자열로 전달할 수 있는 문자열 표현을 반환합니다.

#### toArray() {: #toarray }

- **반환 타입**: `array`
- **반환값**: Cookie 인스턴스의 배열 표현을 반환합니다.

### CookieStore {: #cookiestore }

#### fromCookieHeaders(array $headers[, bool $raw = false]) {: #fromcookieheadersarray-headers-bool-raw-false }

- **매개변수**  
    - **$headers** `array` `Set-Cookie` 헤더 배열
    - **$raw** `bool` URL 인코딩을 사용하지 않을지 여부

- **반환 타입**: `CookieStore`

- **반환값**: `CookieStore` 인스턴스

- **예외**: `CookieException`

`Set-Cookie` 헤더 배열에서 CookieStore를 생성합니다.

#### \__construct(array $cookies) {: #__constructarray-cookies }

- **매개변수**  
    - **$cookies** `array` `Cookie` 객체 배열

- **반환 타입**: `CookieStore`

- **반환값**: `CookieStore` 인스턴스

- **예외**: `CookieException`

#### has(string $name[, string $prefix = ''[, ?string $value = null]]): bool {: #hasstring-name-string-prefix-string-value-null-bool }

- **매개변수**  
    - **$name** `string` 쿠키 이름
    - **$prefix** `string` 쿠키 접두사
    - **$value** `string|null` 쿠키 값

- **반환 타입**: `bool`

- **반환값**: 이름과 접두사로 식별된 `Cookie` 객체가 컬렉션에 존재하는지 확인합니다.

#### get(string $name[, string $prefix = '']): Cookie {: #getstring-name-string-prefix-cookie }

- **매개변수**  
    - **$name** `string` 쿠키 이름
    - **$prefix** `string` 쿠키 접두사

- **반환 타입**: `Cookie`

- **반환값**: 이름과 접두사로 식별된 Cookie 인스턴스를 가져옵니다.

- **예외**: `CookieException`

#### put(Cookie $cookie): CookieStore {: #putcookie-cookie-cookiestore }

- **매개변수**  
    - **$cookie** `Cookie` Cookie 객체

- **반환 타입**: `CookieStore`

- **반환값**: 새로운 `CookieStore` 인스턴스

새로운 쿠키를 저장하고 새로운 컬렉션을 반환합니다. 원본 컬렉션은 변경되지 않습니다.

#### remove(string $name[, string $prefix = '']): CookieStore {: #removestring-name-string-prefix-cookiestore }

- **매개변수**  
    - **$name** `string` 쿠키 이름
    - **$prefix** `string` 쿠키 접두사

- **반환 타입**: `CookieStore`

- **반환값**: 새로운 `CookieStore` 인스턴스

컬렉션에서 쿠키를 제거하고 업데이트된 컬렉션을 반환합니다. 원본 컬렉션은 변경되지 않습니다.

#### dispatch(): void {: #dispatch-void }

!!! important "중요"
    이 메서드는 버전 4.1.6부터 더 이상 사용되지 않으며 4.6.0에서 제거되었습니다.

- **반환 타입**: `void`

저장소의 모든 쿠키를 디스패치합니다.

#### display(): array {: #display-array }

- **반환 타입**: `array`
- **반환값**: 저장소의 모든 쿠키 인스턴스를 반환합니다.

#### clear(): void {: #clear-void }

- **반환 타입**: `void`

쿠키 컬렉션을 초기화합니다.
