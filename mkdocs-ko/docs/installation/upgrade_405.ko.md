# 4.0.4에서 4.0.5로 업그레이드 {: #upgrading-from-404-to-405 }

설치 방법에 해당하는 업그레이드 지침을 참조하십시오.

- [Composer 설치 앱 스타터 업그레이드](installing_composer.md#upgrading)
- [Composer 설치 - 기존 프로젝트에 CodeIgniter4 추가 업그레이드](installing_composer.md#upgrading_1)
- [수동 설치 업그레이드](installing_manual.md#upgrading)

## 주요 기능 변경사항 {: #breaking-enhancements }

### 쿠키 SameSite 지원 {: #cookie-samesite-support }

CodeIgniter 4.0.5에서는 쿠키 SameSite 속성에 대한 설정이 도입되었습니다. 이전 버전에서는 이 속성이 전혀 설정되지 않았습니다. 이제 쿠키의 기본 설정은 `Lax`입니다. 이는 크로스 도메인 컨텍스트에서 쿠키가 처리되는 방식에 영향을 미치므로 프로젝트에서 이 설정을 조정해야 할 수 있습니다. **app/Config/App.php**에는 응답 쿠키와 CSRF 쿠키에 대한 별도 설정이 있습니다.

추가 정보는 [MDN Web Docs](https://developer.mozilla.org/pl/docs/Web/HTTP/Headers/Set-Cookie/SameSite)를 참조하십시오. SameSite 사양은 [RFC 6265](https://tools.ietf.org/html/rfc6265)와 [RFC 6265bis 개정판](https://datatracker.ietf.org/doc/draft-ietf-httpbis-rfc6265bis/?include_text=1)에 설명되어 있습니다.

### Message::getHeader(s) {: #messagegetheaders }

HTTP 레이어는 [PSR-7 준수](https://www.php-fig.org/psr/psr-7/)를 향해 나아가고 있습니다. 이를 위해 `Message::getHeader()`와 `Message::getHeaders()`는 사용 중단되었으며, 각각 `Message::header()`와 `Message::headers()`로 대체해야 합니다. 이는 `Message`를 상속하는 모든 클래스인 `Request`, `Response` 및 그 하위 클래스에도 적용됩니다.

HTTP 레이어의 추가적인 관련 사용 중단 항목:

- `Message::isJSON()`: "Content-Type" 헤더를 직접 확인하십시오
- `Request[Interface]::isValidIP()`: `valid_ip`를 사용하는 Validation 클래스를 사용하십시오
- `Request[Interface]::getMethod()`: `$upper` 매개변수가 제거될 예정이므로 `strtoupper()`를 사용하십시오
- `Request[Trait]::$ipAddress`: 이 프로퍼티는 private으로 변경될 예정입니다
- `Request::$proxyIPs`: 이 프로퍼티는 제거될 예정입니다; `config('App')->proxyIPs`에 직접 접근하십시오
- `Request::__construct()`: 생성자는 더 이상 `Config\App`을 받지 않으며, 전환을 돕기 위해 nullable로 변경되었습니다
- `Response[Interface]::getReason()`: 대신 `getReasonPhrase()`를 사용하십시오
- `Response[Interface]::getStatusCode()`: 명시적 `int` 반환 타입이 제거될 예정입니다 (별도 조치 불필요)

### ResponseInterface {: #responseinterface }

이 인터페이스는 프레임워크 호환 응답 클래스에 필요한 메서드를 포함하도록 설계되었습니다. 프레임워크에서 필요로 하는 여러 메서드가 누락되어 있었으나 이제 추가되었습니다. `ResponseInterface`를 직접 구현하는 클래스가 있다면 업데이트된 요구사항과 호환되어야 합니다. 해당 메서드는 다음과 같습니다:

- `setLastModified($date)`
- `setLink(PagerInterface $pager)`
- `setJSON($body, bool $unencoded = false)`
- `getJSON()`
- `setXML($body)`
- `getXML()`
- `send()`
- `sendHeaders()`
- `sendBody()`
- `setCookie($name, $value = '', $expire = '', $domain = '', $path = '/', $prefix = '', $secure = false, $httponly = false, $samesite = null)`
- `hasCookie(string $name, string $value = null, string $prefix = ''): bool`
- `getCookie(string $name = null, string $prefix = '')`
- `deleteCookie(string $name = '', string $domain = '', string $path = '/', string $prefix = '')`
- `getCookies()`
- `redirect(string $uri, string $method = 'auto', int $code = null)`
- `download(string $filename = '', $data = '', bool $setMime = false)`

이 인터페이스의 사용을 용이하게 하기 위해 이러한 메서드들은 프레임워크의 `Response`에서 `ResponseTrait`으로 이동되었으므로 이를 활용할 수 있으며, `DownloadResponse`는 이제 최대 호환성을 보장하기 위해 직접 `Response`를 상속합니다.

### Config\Services {: #configservices }

서비스 검색이 업데이트되어 서드파티 서비스(모듈을 통해 활성화된 경우)가 코어 서비스보다 우선시될 수 있게 되었습니다. 서드파티 서비스의 올바른 검색을 허용하기 위해 **app/Config/Services.php**의 클래스가 `CodeIgniter\Config\BaseService`를 상속하도록 업데이트하십시오.

## 프로젝트 파일 {: #project-files }

프로젝트 공간(root, app, public, writable)의 많은 파일이 업데이트되었습니다. 이러한 파일들은 시스템 범위 외부에 있으므로 직접 개입하지 않으면 변경되지 않습니다. 프로젝트 공간의 변경사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 찾아보기](https://packagist.org/explore/?query=codeigniter4%20updates).

!!! note "참고"
    버그 수정을 위한 매우 드문 경우를 제외하고, 프로젝트 공간 파일에 대한 변경사항은 애플리케이션을 중단시키지 않습니다. 여기에 명시된 모든 변경사항은 다음 주요 버전까지 선택 사항이며, 필수 변경사항은 위 섹션에서 다룹니다.

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

- `app/Views/*`
- `public/index.php`
- `public/.htaccess`
- `spark`
- `phpunit.xml.dist`
- `composer.json`

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 프로젝트 공간의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- `LICENSE`
- `README.md`
- `app/Config/App.php`
- `app/Config/Autoload.php`
- `app/Config/Boot/development.php`
- `app/Config/Boot/production.php`
- `app/Config/Boot/testing.php`
- `app/Config/Cache.php`
- `app/Config/Constants.php`
- `app/Config/ContentSecurityPolicy.php`
- `app/Config/Database.php`
- `app/Config/DocTypes.php`
- `app/Config/Email.php`
- `app/Config/Encryption.php`
- `app/Config/Events.php`
- `app/Config/Exceptions.php`
- `app/Config/Filters.php`
- `app/Config/ForeignCharacters.php`
- `app/Config/Format.php`
- `app/Config/Generators.php`
- `app/Config/Honeypot.php`
- `app/Config/Images.php`
- `app/Config/Kint.php`
- `app/Config/Logger.php`
- `app/Config/Migrations.php`
- `app/Config/Mimes.php`
- `app/Config/Modules.php`
- `app/Config/Pager.php`
- `app/Config/Paths.php`
- `app/Config/Routes.php`
- `app/Config/Security.php`
- `app/Config/Services.php`
- `app/Config/Toolbar.php`
- `app/Config/UserAgents.php`
- `app/Config/Validation.php`
- `app/Config/View.php`
- `app/Controllers/BaseController.php`
- `app/Controllers/Home.php`
- `app/Views/errors/cli/error_404.php`
- `app/Views/errors/cli/error_exception.php`
- `app/Views/errors/html/debug.css`
- `app/Views/errors/html/debug.js`
- `app/Views/errors/html/error_exception.php`
- `composer.json`
- `env`
- `license.txt`
- `phpunit.xml.dist`
- `public/.htaccess`
- `public/index.php`
- `spark`
