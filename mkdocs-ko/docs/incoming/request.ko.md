# Request 클래스 {: #request-class }

요청 클래스는 HTTP 요청을 객체 지향적으로 표현한 것입니다. 브라우저에서 애플리케이션으로 들어오는 요청과, 애플리케이션에서 외부로 전송하는 요청 모두에 사용됩니다.

이 클래스는 양쪽에서 공통으로 필요한 기능을 제공하며, 각각의 경우에 맞게 Request 클래스를 확장해 특정 기능을 추가한 클래스들이 있습니다. 실제 사용에서는 이러한 클래스를 사용해야 합니다.

자세한 사용법은 [IncomingRequest Class](incomingrequest.md)와 [CURLRequest Class](../libraries/curlrequest.md) 문서를 참고하세요.

## 클래스 레퍼런스 {: #class-reference }

## CodeIgniter\HTTP {: #codeigniterhttp }

### Request {: #request }

#### getIPAddress() {: #getipaddress }

- **반환**: 사용자의 IP 주소(감지 가능한 경우). IP 주소가 유효하지 않으면 `0.0.0.0`을 반환합니다.

- **반환 타입**: `string`

현재 사용자의 IP 주소를 반환합니다. IP 주소가 유효하지 않으면 메서드는 `0.0.0.0`을 반환합니다:

```php
<?php

echo $request->getIPAddress();
```

!!! important "중요"
    이 메서드는 `Config\App::$proxyIPs` 설정을 고려하며, 허용된 프록시 IP의 경우 HTTP 헤더가 보고한 클라이언트 IP 주소를 반환합니다.

##### 리버스 프록시 {: #reverse-proxies }

기본적으로 `getIPAddress()`는 연결 피어의 주소(`REMOTE_ADDR`)를 사용합니다. 리버스 프록시 뒤에 있는 클라이언트 주소를 얻으려면, `Config\App::$proxyIPs`에 프록시 주소나 CIDR 범위와 각 프록시가 유지하는 클라이언트 IP 헤더를 설정하세요:

```
public array $proxyIPs = [
    '10.0.1.200'     => 'X-Forwarded-For',
    '192.168.5.0/24' => 'X-Forwarded-For',
];
```

연결 피어는 해당 헤더가 사용되기 전에 설정된 프록시와 일치해야 합니다.

!!! note "버전 4.7.7에서 변경됨"
    쉼표로 구분된 주소 목록은 오른쪽에서 왼쪽으로 읽힙니다. 동일한 헤더 이름에 대해 설정된 프록시 주소는(대소문자를 구분하지 않고 비교하여) 건너뜁니다. 이러한 프록시와 일치하지 않는 첫 번째 주소가 반환됩니다. 모든 주소가 일치하면 가장 왼쪽 주소가 반환됩니다.

예를 들어, 연결 피어가 `10.0.1.200`이고 헤더가 다음과 같은 경우:

```http
X-Forwarded-For: 127.0.0.1, 203.0.113.195, 192.168.5.21
```

위 설정에서는 `getIPAddress()`가 `203.0.113.195`를 반환합니다. 앞의 값 `127.0.0.1`은 클라이언트가 제공했을 수 있으므로 사용되지 않습니다. `192.168.5.21`이 `X-Forwarded-For`에 등록되어 있지 않다면 대신 그 주소가 반환됩니다. 이를 `X-Real-IP`와 같은 다른 헤더에 등록하더라도 이 체인에서 그 헤더를 통한 우회를 허용하지는 않습니다.

순수한 IPv4 및 IPv6 주소만 지원됩니다. 탐색 중에 잘못되었거나 비어 있는 항목을 만나면 해당 헤더는 무시되며, 메서드는 그 항목을 건너뛰고 이전 항목으로 계속 진행하지 않습니다. `203.0.113.195:4567`이나 `[2001:db8::5]:4567`처럼 포트가 포함된 주소는 지원되지 않습니다. 사용 가능한 설정된 헤더가 없으면 연결 피어의 주소가 사용되며, 그 주소도 유효하지 않으면 `0.0.0.0`이 사용됩니다.

`X-Real-IP`나 Cloudflare의 `CF-Connecting-IP`와 같은 단일 주소 헤더도 `$proxyIPs`에 설정할 수 있습니다. CDN에서 직접 연결하는 경우, 해당 헤더에 대해서는 그 CDN의 주소만 신뢰하세요. CDN과 애플리케이션 사이에 신뢰할 수 있는 로드 밸런서가 있다면, 그 로드 밸런서는 검증된 CDN 트래픽에서만 이 헤더를 받아들이고 다른 경로에서는 이를 제거하거나 교체해야 합니다.

!!! warning "신뢰할 수 있는 프록시 설정"
    관측된 연결 피어를 선택한 헤더에 추가하거나, 신뢰할 수 없는 헤더 내용을 독립적으로 검증된 클라이언트 주소로 교체하는 프록시만 신뢰하세요. 클라이언트가 제공한 헤더를 그대로 전달하는 것만으로는 신뢰할 수 없습니다. 선택한 헤더를 유지하는 모든 신뢰할 수 있는 중간 프록시를 등록하고, 신뢰할 수 없는 클라이언트도 포함하는 범위는 피하세요.

#### isValidIP($ip[, $which = '']) {: #isvalidipip-which }

!!! danger "버전 4.0.5부터 더 이상 권장되지 않음"
    대신 [Validation](../libraries/validation.md)을 사용하세요.

!!! important "중요"
    이 메서드는 더 이상 권장되지 않습니다. 향후 릴리스에서 제거될 예정입니다.

- **매개변수**  
    - **$ip** `string` IP 주소
    - **$which** `string` IP 프로토콜(`ipv4` 또는 `ipv6`)

- **반환**: 주소가 유효하면 true, 그렇지 않으면 false

- **반환 타입**: `bool`

IP 주소를 입력으로 받아 해당 주소가 유효한지 여부에 따라 true 또는 false(불리언)를 반환합니다.

!!! note "참고"
    `$request->getIPAddress()` 메서드는 위에서 IP 주소를 자동으로 검증합니다.

    ```php
    <?php

    if (! $request->isValidIP($ip)) {
        echo 'Not Valid';
    } else {
        echo 'Valid';
    }
    ```

두 번째 선택 매개변수로 `ipv4` 또는 `ipv6` 문자열을 받아 IP 형식을 지정할 수 있습니다. 기본값은 두 형식 모두를 검사합니다.

#### getMethod() {: #getmethod }

- **반환**: HTTP 요청 메서드
- **반환 타입**: `string`

`$_SERVER['REQUEST_METHOD']`를 반환합니다.

```php
<?php

echo $request->getMethod(); // 출력: POST
```

#### setMethod($method) {: #setmethodmethod }

!!! danger "버전 4.0.5부터 더 이상 권장되지 않음"
    대신 `CodeIgniter\HTTP\Request::withMethod()`를 사용하세요.

- **매개변수**  
    - **$method** `string` 요청 메서드를 설정합니다. 요청을 스푸핑할 때 사용됩니다.

- **반환**: 이 요청

- **반환 타입**: `Request`

#### withMethod($method) {: #withmethodmethod }

!!! success "버전 4.0.5부터 사용 가능"

- **매개변수**  
    - **$method** `string` 요청 메서드를 설정합니다.

- **반환**: 새 요청 인스턴스

- **반환 타입**: `Request`

#### getServer([$index = null[, $filter = null[, $flags = null]]]) {: #getserverindex-null-filter-null-flags-null }

- **매개변수**  
    - **$index** `mixed` 값 이름
    - **$filter** `int` 적용할 필터의 유형입니다. 필터 목록은 [PHP manual](https://www.php.net/manual/en/filters.php)에서 확인할 수 있습니다.
    - **$flags** `int|array` 적용할 플래그입니다. 플래그 목록은 [PHP manual](https://www.php.net/manual/en/filter.constants.php#filter.constants.flags.generic)에서 확인할 수 있습니다.

- **반환**: 항목이 존재하면 `$_SERVER` 값, 없으면 null

- **반환 타입**: `mixed`

이 메서드는 [IncomingRequest Class](incomingrequest.md)의 `getPost()`, `getGet()`, `getCookie()` 메서드와 동일하지만, 서버 데이터(`$_SERVER`)를 가져옵니다:

```php
<?php

$request->getServer('some_data');
```

여러 `$_SERVER` 값을 배열로 반환하려면 필요한 키들을 배열로 전달하세요.

```php
<?php

$request->getServer(['SERVER_PROTOCOL', 'REQUEST_URI']);
```

#### getEnv([$index = null[, $filter = null[, $flags = null]]]) {: #getenvindex-null-filter-null-flags-null }

!!! danger "버전 4.4.4부터 더 이상 권장되지 않음"
    이 메서드는 초기 시점에서는 작동하지 않습니다. 대신 `env()`를 사용하세요.

- **매개변수**  
    - **$index** `mixed` 값 이름
    - **$filter** `int` 적용할 필터의 유형입니다. 필터 목록은 [PHP manual](https://www.php.net/manual/en/filters.php)에서 확인할 수 있습니다.
    - **$flags** `int|array` 적용할 플래그입니다. 플래그 목록은 [PHP manual](https://www.php.net/manual/en/filter.constants.php#filter.constants.flags.generic)에서 확인할 수 있습니다.

- **반환**: `$_ENV` 항목 값(찾으면 반환, 없으면 null)

- **반환 타입**: `mixed`

이 메서드는 [IncomingRequest Class](incomingrequest.md)의 `getPost()`, `getGet()`, `getCookie()` 메서드와 동일하지만, 환경 변수 데이터(`$_ENV`)를 가져옵니다:

```php
<?php

$request->getEnv('some_data');
```

여러 `$_ENV` 값을 배열로 반환하려면 필요한 키들을 배열로 전달하세요.

```php
<?php

$request->getEnv(['CI_ENVIRONMENT', 'S3_BUCKET']);
```

#### setGlobal($method, $value) {: #setglobalmethod-value }

- **매개변수**  
    - **$method** `string` 메서드 이름
    - **$value** `mixed` 추가할 데이터

- **반환**: 이 요청

- **반환 타입**: `Request`

`$_GET`, `$_POST` 등과 같은 PHP 전역 변수의 값을 수동으로 설정할 수 있게 합니다.

#### fetchGlobal($method [, $index = null[, $filter = null[, $flags = null]]]) {: #fetchglobalmethod-index-null-filter-null-flags-null }

- **매개변수**  
    - **$method** `string` 입력 필터 상수
    - **$index** `mixed` 값 이름
    - **$filter** `int` 적용할 필터의 유형입니다. 필터 목록은 [PHP manual](https://www.php.net/manual/en/filters.php)에서 확인할 수 있습니다.
    - **$flags** `int|array` 적용할 플래그입니다. 플래그 목록은 [PHP manual](https://www.php.net/manual/en/filter.constants.php#filter.constants.flags.generic)에서 확인할 수 있습니다.

- **반환 타입**: `mixed`

쿠키, GET, POST 등과 같은 전역에서 하나 이상의 항목을 가져옵니다. 필요에 따라 필터를 전달하여 입력을 필터링할 수 있습니다.
