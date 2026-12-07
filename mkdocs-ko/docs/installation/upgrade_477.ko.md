# 4.7.6에서 4.7.7로 업그레이드 {: #upgrading-from-476-to-477 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### 와일드카드 유효성 검사 {: #wildcard-validation }

이제 와일드카드 규칙은 빈 배열 키나 점(dot)이 포함된 배열 키, 배열 값인 리프(leaf) 아래의 값을 포함하여 일치하는 모든 값을 검사합니다. 최상위 `*` 규칙은 이제 모든 입력 필드를 검사합니다. 이전에는 이러한 값이 건너뛰어져 통과했던 입력이 이제는 유효성 검사에 실패할 수 있습니다.

와일드카드 오류의 경우, `getErrors()`가 반환하는 키에서 배열 키 안의 점과 백슬래시가 이제 이스케이프됩니다. 애플리케이션이 이러한 오류 키를 폼 필드에 매핑한다면 이스케이프된 문자를 고려하세요. [배열 데이터에 대한 규칙 설정](../libraries/validation.md#setting-rules-for-array-data)을 참조하세요.

사용자 정의 규칙에 전달되는 구체적인 `$field` 값과 `getErrors()`가 반환하는 키는 일치하는 필드를 식별하지만, 항상 유효한 `dot_array_search()` 경로인 것은 아닙니다. `$field`로부터 관련 필드 경로를 도출하는 사용자 정의 규칙을 검토하세요. 영향을 받는 키 형태는 [클로저 규칙 사용](../libraries/validation.md#using-closure-rule)을 참조하세요.

### 이중 인코딩된 URI 경로 {: #double-encoded-uri-paths }

URI 정규화는 이제 첫 번째 디코딩 과정 이후 남아 있는 퍼센트 기호를 인코딩합니다. 라우터는 더 이상 이를 추가 경로 문자로 디코딩할 수 없습니다. 예를 들어, `/%2569nternal`에 대한 요청은 더 이상 `/internal`로 정의된 라우트와 일치하지 않습니다.

`Config\App::$uriProtocol`이 `PATH_INFO`로 설정된 경우, 이미 디코딩된 서버 값 안의 퍼센트 기호는 리터럴 문자로 처리되며 다시 디코딩되지 않습니다.

라우트 URL에서 의도적으로 이중 인코딩된 경로 문자를 사용하는 애플리케이션은 해당 URL을 단일 인코딩을 사용하도록 수정해야 합니다. 애플리케이션이 라우트 매개변수로 리터럴 퍼센트 인코딩 텍스트가 필요한 경우, 라우터가 다시 디코딩해주기를 기대하는 대신 해당 매개변수를 명시적으로 처리하고 검증하세요. 파일을 열기 전에는 계속해서 파일 경로를 독립적으로 검증하세요.

### 물음표 바인드가 더 이상 따옴표로 묶인 값 안에서 치환되지 않음 {: #positional-binds-are-no-longer-replaced-inside-quoted-values }

보안상의 이유로, 물음표 바인드 마커(`?`)는 이제 따옴표로 묶인 문자열, 따옴표로 묶인 식별자, SQL 주석 바깥에서만 치환됩니다. 이는 물음표 바인드가 따옴표로 묶인 문자열 안의 마커를 항상 무시해 왔다는 4.7.6 업그레이드 가이드의 지나치게 광범위한 서술을 바로잡습니다. 일부 SQL 따옴표 형식과 이스케이프된 따옴표는 올바르게 처리되지 않았습니다. 자세한 내용은 [보안 권고 GHSA-fwrw-3m6c-cwjh](https://github.com/codeigniter4/CodeIgniter4/security/advisories/GHSA-fwrw-3m6c-cwjh)를 참조하세요.

이러한 위치에서 마커가 치환되는 것에 의존했던 쿼리는 수정이 필요합니다. 예를 들어 두 개의 바인드를 사용하는 PostgreSQL의 `DO $$ BEGIN PERFORM ?; END $$; SELECT ?`는 이제 치환 가능한 마커가 하나뿐입니다. 바인드 개수가 일치하지 않으므로 해당 쿼리는 그대로 유지됩니다. 이스케이프가 비활성화된 상태에서 ``SELECT * FROM `?` ``와 같이 따옴표로 묶인 식별자 안에 있는 마커도 마찬가지로 그대로 유지됩니다. 이스케이프되지 않은 바인드나 `RawSql` 값이 따옴표로 묶인 문자열 안에서 사용된 경우에도 동일하게 적용됩니다.

값 마커는 따옴표 바깥으로 옮기고 완전한 값을 바인드하세요. 동적 식별자나 SQL 본문의 경우, 적절한 식별자 이스케이프를 사용하여 신뢰할 수 있거나 검증된 입력으로부터 SQL을 명시적으로 구성하세요. 따옴표로 묶인 식별자나 본문 안에 있는 바인드 마커는 매개변수가 아닙니다.

### 파일 캐시가 디렉터리 구분자를 거부함 {: #file-cache-rejects-directory-separators }

보안상의 이유로, `FileHandler::validateKey()`는 이제 `Config\Cache::$reservedCharacters` 설정과 관계없이 캐시 항목 파일명에 포함된 `/`, `\` 및 널 바이트를 거부합니다. 이 설정이 완화되어 있어도 캐시 키는 더 이상 캐시 디렉터리 바깥을 가리킬 수 없습니다.

기본 설정에서는 `/`, `\`, `:`가 이미 예약 문자이므로 대부분의 애플리케이션은 영향을 받지 않습니다. 핸들러 간에 하나의 키 네임스페이스를 공유하기 위해 `$reservedCharacters`를 비워두고 File 캐시 키에 디렉터리 구분자를 사용한 애플리케이션은 이제 `InvalidArgumentException`을 받게 됩니다. `$reservedCharacters`를 완화하는 대신, 정해진 형식의 식별자로 키를 구성하거나 입력값을 해시하세요. [캐싱](../libraries/caching.md)을 참조하세요.

### 환경별 라우트 콜백 {: #environment-route-callbacks }

`Config\Routing::$autoRoute`와 `Config\Feature::$autoRoutesImproved`가 모두 `true`인 경우, 정의된 라우트에서 사용되는 컨트롤러를 수집할 때(예: 자동 라우팅된 요청을 정의된 라우트와 비교 검사하거나 `php spark routes`를 실행할 때), 다른 환경을 위해 `$routes->environment()`에 전달된 콜백도 해당 콜백이 사용하는 컨트롤러를 찾기 위해서만 실행됩니다. 완료된 콜백은 다시 실행되지 않으며, 예외를 던진 콜백은 보류 상태로 남아 다음에 컨트롤러를 수집할 때 다시 시도됩니다. 이러한 콜백의 라우트, 이름, 필터는 등록되지 않으며, `set404Override()`, `setAutoRoute()`, `addPlaceholder()`와 같이 콜백이 변경한 라우트 설정은 이후 복원됩니다. 이를 통해, 예를 들어 개발 전용 컨트롤러가 프로덕션 환경에서 자동 라우팅(개선)을 통해 접근되는 것을 방지합니다.

라우트 선언을 변경할 필요는 없습니다. 콜백이 라우트 선언 이상의 작업을 수행한다면, 해당 작업을 콜백 바깥으로 옮기고 `ENVIRONMENT === 'development'`와 같은 환경 검사로 보호하세요. 라우트 수집 바깥에서 발생하는 콜백의 다른 부수 효과는 롤백되지 않으며, 콜백이 던지는 예외도 포착되지 않습니다.

자동 라우팅이 비활성화되어 있거나 자동 라우팅(레거시)을 사용하는 경우에는 다른 환경을 위한 콜백이 실행되지 않습니다.

### 프록시 뒤에서의 클라이언트 IP 확인 {: #client-ip-resolution-behind-proxies }

`getIPAddress()`는 더 이상 쉼표로 구분된 클라이언트 IP 헤더에서 무조건 가장 왼쪽 주소를 선택하지 않습니다. 이는 신뢰할 수 있는 리버스 프록시가 유지하고 추가하는 헤더를 제공하여 클라이언트가 자신의 주소를 스푸핑하는 것을 방지합니다.

클라이언트 IP 헤더를 사용하기 전에는 여전히 직접 연결된 피어(peer)가 `Config\App::$proxyIPs`와 일치해야 합니다. 이제 선택된 헤더는 오른쪽에서 왼쪽으로 읽히며, 대소문자를 구분하지 않고 비교하여 동일한 헤더 이름에 설정된 프록시 주소만 건너뜁니다. 그러한 프록시와 일치하지 않는 첫 번째 주소가 반환됩니다. 모든 주소가 일치하면 이전과 같이 가장 왼쪽 주소가 반환됩니다.

여러 프록시 뒤에 있는 원래 클라이언트 주소를 복구하려면, 선택된 헤더를 유지하는 모든 신뢰할 수 있는 중간 프록시를 등록하세요. 예를 들어:

```
public array $proxyIPs = [
    '10.0.1.200'     => 'X-Forwarded-For',
    '192.168.5.0/24' => 'X-Forwarded-For',
];
```

이 설정에서 `REMOTE_ADDR`가 `10.0.1.200`으로 설정되어 있다면, `127.0.0.1, 203.0.113.195, 192.168.5.21`을 포함하는 헤더는 `203.0.113.195`를 반환합니다. 중간 프록시 `192.168.5.21`이 `X-Forwarded-For`용으로 등록되어 있지 않다면 대신 해당 주소가 반환됩니다. `X-Real-IP`와 같이 다른 헤더용으로 설정된 항목은 `X-Forwarded-For` 체인에서 해당 프록시를 통한 통과를 허용하지 않습니다.

로드 밸런서 앞에 신뢰할 수 있는 CDN이 있는 경우, 해당 CDN의 주소 범위를 동일한 헤더에 등록하세요. 그렇지 않으면 동일한 CDN 노드 뒤에 있는 클라이언트들이 보고되는 IP를 공유하게 되어 `getIPAddress()`를 기준으로 한 스로틀링(throttling)에 영향을 미칩니다.

또는, 클라이언트로부터 직접 연결을 받는 프록시가 클라이언트가 제공한 값을 덮어쓰는 단일 주소 헤더를 설정하도록 구성하고, 대신 해당 헤더를 사용하세요. 예를 들어 nginx의 경우:

```nginx
proxy_set_header X-Real-IP $remote_addr;
```

```
public array $proxyIPs = [
    '10.0.1.200' => 'X-Real-IP',
];
```

다운스트림 프록시는 이 검증된 값을 보존해야 하며, 이 값을 설정하는 프록시를 우회하는 요청을 차단해야 합니다.

Cloudflare의 `CF-Connecting-IP`와 같은 CDN 전용 헤더의 경우, 필요한 신뢰 설정은 [리버스 프록시](../incoming/request.md#reverse-proxies)를 참조하세요.

검사하는 각 주소는 순수한 IPv4 또는 IPv6 주소여야 합니다. 순회 중 유효하지 않거나 비어 있는 항목을 만나면 해당 헤더는 무시되며, 더 왼쪽을 탐색하기 위해 항목을 건너뛰는 일은 없습니다. `203.0.113.195:4567`이나 `[2001:db8::5]:4567`처럼 포트를 포함하는 주소는 지원되지 않습니다. 포트 없이 주소를 제공하도록 프록시를 구성하거나, 별도의 신뢰할 수 있는 클라이언트 IP 헤더를 사용하세요. 사용 가능한 설정된 헤더를 찾지 못하면 `getIPAddress()`는 연결 피어의 주소로 대체되며, 그 주소도 유효하지 않으면 `0.0.0.0`이 됩니다.

접근 제어, 스로틀링, 세션 IP 일치 확인, 로깅 등에 반환된 주소를 사용하는 애플리케이션은 검토하세요. 기존 프록시 체인에 대해 이제 다른 주소가 반환될 수 있습니다. `X-Real-IP`와 같은 단일 주소 헤더는 계속 동작합니다. 기본값인 빈 `$proxyIPs` 설정은 변경되지 않았습니다.

선택된 헤더의 처리 방식을 신뢰할 수 있는 프록시 주소나 네트워크만 신뢰하세요. 신뢰할 수 있는 프록시 목록에 클라이언트 네트워크를 포함하지 마세요. 신뢰할 수 있는 프록시는 관찰된 연결 피어를 체인에 추가하거나, 신뢰할 수 없는 헤더 내용을 독립적으로 검증된 주소로 교체해야 합니다. 클라이언트가 제공한 헤더를 그대로 전달하는 것만으로는 충분하지 않습니다.

### 세션 ID가 이제 검증됨 {: #session-ids-are-now-validated }

내장 세션 핸들러는 이제 클라이언트가 제공한 ID를 검증하므로, CodeIgniter가 이미 활성화해 둔 `session.use_strict_mode` 설정이 실제로 적용됩니다. 요청이 세션 저장소에 존재하지 않는 ID를 제공하면, PHP는 이를 그대로 받아들이는 대신 새 ID를 생성합니다. 저장소에 여전히 남아 있는 기존 서버 발급 세션은 계속 정상적으로 동작합니다.

검증은 클라이언트가 제공하는 각 세션 ID에 대해 수행됩니다. 따라서 데이터베이스, Redis, Memcached 핸들러는 기존 세션을 읽기 전에 추가로 존재 여부를 확인합니다.

발급되지 않은 세션 ID를 의도적으로 설정하는 애플리케이션은 대신 서버가 세션을 생성하도록 해야 합니다.

`validateId()`나 `updateTimestamp()`를 정의하지 않고 `BaseHandler`를 확장한 사용자 정의 핸들러는 변경할 필요가 없습니다. 기본 `validateId()`는 여전히 모든 ID를 허용합니다. 사용자 정의 저장소에 엄격 모드를 적용하려면 이를 재정의하세요. `BaseHandler`는 이제 `SessionUpdateTimestampHandlerInterface`를 구현합니다. 하위 클래스가 이미 두 메서드 중 하나를 정의하고 있다면, 해당 시그니처는 `validateId(string $id): bool`이나 `updateTimestamp(string $id, string $data): bool`과 호환되어야 합니다. `bool` 반환 타입 누락을 포함하여 호환되지 않는 시그니처가 있으면 PHP가 클래스를 로드할 때 치명적 오류가 발생합니다. 업그레이드하기 전에 이러한 메서드를 수정하세요.

## 동작 변경사항 {: #behavior-changes }

### `form_open()`의 폼 헬퍼 이스케이프 {: #form-helper-escaping-in-form_open }

`form_open()`은 이제 `esc()`를 사용하여 `$action` 속성 값을 이스케이프합니다.

이전에는 `form_open()`이 이스케이프 없이 `$action`을 `<form action="...">`에 직접 연결했습니다. `form_open()`은 이제 이스케이프되지 않은 URL 또는 URI 문자열을 기대합니다. 이전에 `$action`을 HTML 이스케이프했던(예: `esc()`나 `htmlspecialchars()`로 미리 이스케이프한) 애플리케이션은 해당 이스케이프 처리를 제거해야 합니다. 그렇지 않으면 `&amp;`와 같은 값이 이중으로 이스케이프되어 `&amp;amp;`가 됩니다.

### `img()`와 `script_tag()`의 HTML 헬퍼 이스케이프 {: #html-helper-escaping-in-img-and-script_tag }

`img()`와 `script_tag()`는 이제 `esc()`를 사용하여 `src`와 속성 값을 이스케이프합니다:

- `img()`는 `src`(상대 URI 포함)와 `$src` 배열의 속성 값을 이스케이프하며, 이는 `$attributes`에 사용되는 `stringify_attributes()`와 일치합니다.
- `script_tag()`는 `src`와 `$src`의 `null`이 아닌 속성 값을 이스케이프합니다.

이전에는 `img()`가 상대 `src` 문자열이나 `$src` 배열의 값을 이스케이프하지 않았고, `script_tag()`도 `src`나 어떤 속성 값도 이스케이프하지 않았습니다. 이미 HTML 이스케이프된 값(예: `esc()`나 `htmlspecialchars()`로 미리 이스케이프된 값)을 전달했던 애플리케이션은 이제 `&amp;`가 `&amp;amp;`가 되는 것과 같이 이중으로 이스케이프된 결과를 보게 됩니다. 헬퍼가 값을 한 번만 이스케이프하도록 대신 원시의 이스케이프되지 않은 값을 전달하세요.

### 링크 함수에서의 URL 헬퍼 이스케이프 {: #url-helper-escaping-in-link-functions }

`anchor()`, `anchor_popup()`, `mailto()`는 이제 `href` 속성에서 `esc()`로 URL이나 이메일 주소를 이스케이프하며, `anchor_popup()`은 `onclick`의 JavaScript 문자열에 대해서도 이를 이스케이프합니다. 제목이 주어지지 않으면 제목으로 사용되는 URL이나 이메일 주소도 이스케이프됩니다.

이전에는 이러한 값이 원시 HTML로 삽입되었습니다. 이미 HTML 이스케이프된 URL(예: `a?x=1&amp;y=2`)을 전달했던 애플리케이션은 이제 이중으로 이스케이프된 결과를 보게 됩니다. 대신 원시 URL을 전달하세요. `$title` 인수는 여전히 원시 HTML로 삽입됩니다.

### URL 헬퍼 `auto_link()` {: #url-helper-auto_link }

보안상의 이유로, `auto_link()`는 더 이상 `javascript`,
`vbscript`, `data` 스킴을 사용하는 URL에 대해 링크를 생성하지 않습니다. `://`가 뒤따르는 다른 URI 스킴과
`www.`로 시작하는 URL은 계속 지원됩니다.

일치하는 URL은 이제 `href` 속성과 링크 텍스트 양쪽에서 HTML 이스케이프되며,
기존 HTML 엔터티는 이중으로 이스케이프되지 않습니다. 따옴표나 앰퍼샌드가 포함된 URL의 경우 결과 HTML 소스가
달라질 수 있습니다. 닫히지 않은 것을 포함하여 HTML 태그나 주석 안에 있는 URL과 이메일 주소는 더 이상 변환되지 않으며, 생성된
URL 링크 안의 이메일 주소도 더 이상 별도로 처리되지 않습니다.

`auto_link()`는 여전히 기존 HTML을 보존하며 HTML 새니타이저가 아닙니다. 신뢰할 수 없는 텍스트의 경우,
링크로 변환하기 전에 [esc()](../general/common_functions.md)를 적용하세요:

```php
echo auto_link(esc($userText));
```

### 대문자가 아닌 HTTP 메서드도 이제 메서드 필터와 CSRF 보호를 실행함 {: #non-uppercase-http-methods-now-run-method-filters-and-csrf-protection }

대문자가 아닌 HTTP 메서드를 그대로 PHP에 전달하는 서버에서는, `post`와 같은 요청이 `POST` 핸들러로 라우팅되면서도 `Config\Filters::$methods['POST']`에 설정된 필터와 CSRF 검증을 건너뛰었습니다. 이러한 요청은 이제 대문자 요청과 동일한 메서드별 필터와 CSRF 검사를 실행합니다. `IncomingRequest::is()`와 자동 리다이렉트 상태 선택도 이를 일관되게 처리합니다. `getMethod()`는 여전히 전달받은 그대로의 메서드를 반환합니다.

JSON도 멀티파트도 아닌 `PUT`, `PATCH`, `DELETE` 요청의 경우, `Validation::withRequest()`는 메서드가 대문자가 아닐 때 `$_REQUEST` 대신 원시 본문을 읽습니다.

대문자가 아닌 메서드를 전송하는 클라이언트를 사용하는 애플리케이션은 표준 대문자 메서드를 전송하고 필요한 경우 유효한 CSRF 토큰을 함께 제공해야 합니다. 이전에는 토큰 없이도 허용되던 요청이 이제는 403 응답을 받을 수 있습니다. 전역 필터와 라우트별 필터는 영향을 받지 않습니다.

## 프로젝트 파일 {: #project-files }

**프로젝트 공간** (root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

!!! note "참고"
    프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 탐색](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

#### 설정 {: #config }

- app/Config/App.php
- app/Config/Boot/development.php
- app/Config/Boot/production.php
- app/Config/Boot/testing.php
- app/Config/Constants.php
- app/Config/Events.php
- app/Config/Modules.php
- app/Config/WorkerMode.php
    - 기본 `$persistentServices`에는 더 이상 `routes`가 포함되지 않습니다. 기존에 설치된 환경은 이 파일의 자체 사본을 그대로 유지합니다. Worker Mode에서 라우트의 `hostname`이나 `subdomain` 옵션을 사용한다면, 요청마다 라우트가 다시 로드되도록 `$persistentServices`에서 `routes`를 제거하세요. [지속 서비스](worker_mode.md#persistent-services)를 참조하세요.

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- app/Config/App.php
- app/Config/Boot/development.php
- app/Config/Boot/production.php
- app/Config/Boot/testing.php
- app/Config/Constants.php
- app/Config/Events.php
- app/Config/Modules.php
- app/Config/WorkerMode.php
