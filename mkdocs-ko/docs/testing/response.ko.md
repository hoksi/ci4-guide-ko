# 응답 테스트 {: #testing-responses }

`TestResponse` 클래스는 테스트 케이스에서 응답을 파싱하고 테스트하는 데 유용한 다양한 함수를 제공합니다. 일반적으로 `TestResponse`는 [컨트롤러 테스트](controllers.md) 또는 [HTTP 기능 테스트](feature.md)의 결과로 제공되지만, 임의의 `ResponseInterface`를 사용하여 직접 생성할 수도 있습니다:

```php
$result = new \CodeIgniter\Test\TestResponse($response);
$result->assertOK();
```

## 응답 테스트하기 {: #testing-the-response }

테스트 결과로 `TestResponse`를 받았든 직접 생성했든, 테스트에서 사용할 수 있는 다양한 새로운 어설션들이 있습니다.

### 요청/응답 접근 {: #accessing-requestresponse }

#### request() {: #request }

테스트 중에 설정된 경우 Request 객체에 직접 접근할 수 있습니다:

```php
$request = $results->request();
```

#### response() {: #response }

이를 통해 응답 객체에 직접 접근할 수 있습니다:

```php
$response = $results->response();
```

### 응답 상태 확인 {: #checking-response-status }

#### isOK() {: #isok }

응답이 "정상"으로 판단되는지 여부에 따라 불리언 true/false를 반환합니다. 이는 주로 200번대 또는 300번대의 응답 상태 코드로 결정됩니다. 리다이렉트가 아닌 경우 빈 본문은 유효하지 않은 것으로 간주됩니다.

```php
if ($result->isOK()) {
    // ...
}
```

#### assertOK() {: #assertok }

이 어설션은 단순히 `isOK()` 메서드를 사용하여 응답을 테스트합니다. `assertNotOK()`은 이 어설션의 반대입니다.

```php
$result->assertOK();
```

#### isRedirect() {: #isredirect }

응답이 리다이렉트 응답인지 여부에 따라 불리언 true/false를 반환합니다.

```php
if ($result->isRedirect()) {
    // ...
}
```

#### assertRedirect() {: #assertredirect }

응답이 RedirectResponse의 인스턴스임을 어설션합니다. `assertNotRedirect()`은 이 어설션의 반대입니다.

```php
$result->assertRedirect();
```

#### assertRedirectTo() {: #assertredirectto }

응답이 RedirectResponse의 인스턴스이고 목적지가 주어진 URI와 일치하는지 어설션합니다.

```php
$result->assertRedirectTo('foo/bar');
```

#### getRedirectUrl() {: #getredirecturl }

RedirectResponse에 설정된 URL을 반환하거나, 실패 시 null을 반환합니다.

```php
$url = $result->getRedirectUrl();
$this->assertEquals(site_url('foo/bar'), $url);
```

#### assertStatus(int $code) {: #assertstatusint-code }

반환된 HTTP 상태 코드가 `$code`와 일치하는지 어설션합니다.

```php
$result->assertStatus(403);
```

### 세션 어설션 {: #session-assertions }

#### assertSessionHas(string $key, $value = null) {: #assertsessionhasstring-key-value-null }

결과 세션에 값이 존재하는지 어설션합니다. `$value`가 전달된 경우 변수의 값이 지정된 값과 일치하는지도 함께 어설션합니다.

```php
$result->assertSessionHas('logged_in', 123);
```

#### assertSessionMissing(string $key) {: #assertsessionmissingstring-key }

결과 세션에 지정된 `$key`가 포함되지 않는지 어설션합니다.

```php
$result->assertSessionMissing('logged_in');
```

### 헤더 어설션 {: #header-assertions }

#### assertHeader(string $key, $value = null) {: #assertheaderstring-key-value-null }

응답에 `$key`라는 이름의 헤더가 존재하는지 어설션합니다. `$value`가 비어 있지 않은 경우 값이 일치하는지도 함께 어설션합니다.

```php
$result->assertHeader('Content-Type', 'text/html');
```

#### assertHeaderMissing(string $key) {: #assertheadermissingstring-key }

응답에 `$key`라는 이름의 헤더가 존재하지 않는지 어설션합니다.

```php
$result->assertHeader('Accepts');
```

### 쿠키 어설션 {: #cookie-assertions }

#### assertCookie(string $key, $value = null, string $prefix = '') {: #assertcookiestring-key-value-null-string-prefix }

응답에 `$key`라는 이름의 쿠키가 존재하는지 어설션합니다. `$value`가 비어 있지 않은 경우 값이 일치하는지도 함께 어설션합니다. 필요한 경우 세 번째 매개변수로 쿠키 접두사를 설정할 수 있습니다.

```php
$result->assertCookie('foo', 'bar');
```

#### assertCookieMissing(string $key) {: #assertcookiemissingstring-key }

응답에 `$key`라는 이름의 쿠키가 존재하지 않는지 어설션합니다.

```php
$result->assertCookieMissing('ci_session');
```

#### assertCookieExpired(string $key, string $prefix = '') {: #assertcookieexpiredstring-key-string-prefix }

`$key`라는 이름의 쿠키가 존재하지만 만료되었는지 어설션합니다. 필요한 경우 두 번째 매개변수로 쿠키 접두사를 설정할 수 있습니다.

```php
$result->assertCookieExpired('foo');
```

### DOM 헬퍼 {: #dom-helpers }

반환된 응답에는 응답 내의 HTML 출력을 검사하는 다양한 헬퍼 메서드가 포함되어 있습니다. 이 메서드들은 테스트의 어설션 내에서 유용하게 사용할 수 있습니다.

#### see() {: #see }

페이지의 텍스트가 단독으로 존재하는지, 또는 type, class, id로 지정된 태그 내에 더 구체적으로 존재하는지 여부에 따라 불리언 true/false를 반환합니다:

```php
// Check that "Hello World" is on the page
if ($results->see('Hello World')) {
    // ...
}

// Check that "Hello World" is within an h1 tag
if ($results->see('Hello World', 'h1')) {
    // ...
}

// Check that "Hello World" is within an element with the "notice" class
if ($results->see('Hello World', '.notice')) {
    // ...
}

// Check that "Hello World" is within an element with id of "title"
if ($results->see('Hello World', '#title')) {
    // ...
}
```

`dontSee()` 메서드는 정반대입니다:

```php
// Checks that "Hello World" does NOT exist on the page
if ($results->dontSee('Hello World')) {
    // ...
}

// Checks that "Hellow World" does NOT exist within any h1 tag
if ($results->dontSee('Hello World', 'h1')) {
    // ...
}
```

#### seeElement() {: #seeelement }

`seeElement()`와 `dontSeeElement()`는 이전 메서드들과 매우 유사하지만, 요소의 값은 확인하지 않습니다. 대신 페이지에 요소가 존재하는지만 단순히 확인합니다:

```php
// Check that an element with class 'notice' exists
if ($results->seeElement('.notice')) {
    // ...
}

// Check that an element with id 'title' exists
if ($results->seeElement('#title')) {
    // ...
}

// Verify that an element with id 'title' does NOT exist
if ($results->dontSeeElement('#title')) {
    // ...
}
```

#### seeLink() {: #seelink }

`seeLink()`를 사용하여 지정된 텍스트가 있는 링크가 페이지에 존재하는지 확인할 수 있습니다:

```php
// Check that a link exists with 'Upgrade Account' as the text::
if ($results->seeLink('Upgrade Account')) {
    // ...
}

// Check that a link exists with 'Upgrade Account' as the text, AND a class of 'upsell'
if ($results->seeLink('Upgrade Account', '.upsell')) {
    // ...
}
```

#### seeInField() {: #seeinfield }

`seeInField()` 메서드는 이름과 값이 있는 입력 태그가 존재하는지 확인합니다:

```php
// Check that an input exists named 'user' with the value 'John Snow'
if ($results->seeInField('user', 'John Snow')) {
    // ...
}

// Check a multi-dimensional input
if ($results->seeInField('user[name]', 'John Snow')) {
    // ...
}
```

#### seeCheckboxIsChecked() {: #seecheckboxischecked }

마지막으로, `seeCheckboxIsChecked()` 메서드를 사용하여 체크박스가 존재하고 선택되었는지 확인할 수 있습니다:

```php
// Check if checkbox is checked with class of 'foo'
if ($results->seeCheckboxIsChecked('.foo')) {
    // ...
}

// Check if checkbox with id of 'bar' is checked
if ($results->seeCheckboxIsChecked('#bar')) {
    // ...
}
```

#### seeXPath() {: #seexpath }

!!! success "버전 4.5.0부터 사용 가능"

`seeXPath()`를 사용하면 xpath의 모든 기능을 활용할 수 있습니다. 이 메서드는 DOMXPath 객체를 직접 사용하여 더 복잡한 표현식을 작성하려는 고급 사용자를 위한 것입니다:

```php
// Check that h1 element which contains class "heading" is on the page
if ($results->seeXPath('//h1[contains(@class, "heading")]')) {
    // ...
}

// Check that h1 element which contains class "heading" have a text "Hello World"
if ($results->seeXPath('//h1[contains(@class, "heading")][contains(.,"Hello world")]')) {
    // ...
}
```

`dontSeeXPath()` 메서드는 정반대입니다:

```php
// Check that h1 element which contains class "heading" does NOT exist on the page
if ($results->dontSeeXPath('//h1[contains(@class, "heading")]')) {
    // ...
}

// Check that h1 element which contains class "heading" and text "Hello World" does NOT exist on the page
if ($results->dontSeeXPath('//h1[contains(@class, "heading")][contains(.,"Hello world")]')) {
    // ...
}
```

### DOM 어설션 {: #dom-assertions }

다음 어설션을 사용하여 응답 본문에 특정 요소/텍스트 등이 존재하는지 테스트할 수 있습니다.

#### assertSee(string $search = null, string $element = null) {: #assertseestring-search-null-string-element-null }

페이지에 텍스트/HTML이 단독으로 또는 type, class, id로 지정된 태그 내에 더 구체적으로 존재하는지 어설션합니다:

```php
// Verify that "Hello World" is on the page
$result->assertSee('Hello World');

// Verify that "Hello World" is within an h1 tag
$result->assertSee('Hello World', 'h1');

// Verify that "Hello World" is within an element with the "notice" class
$result->assertSee('Hello World', '.notice');

// Verify that "Hello World" is within an element with id of "title"
$result->assertSee('Hello World', '#title');
```

#### assertDontSee(string $search = null, string $element = null) {: #assertdontseestring-search-null-string-element-null }

`assertSee()` 메서드의 정반대를 어설션합니다:

```php
// Verify that "Hello World" does NOT exist on the page
$results->assertDontSee('Hello World');

// Verify that "Hello World" does NOT exist within any h1 tag
$results->assertDontSee('Hello World', 'h1');
```

#### assertSeeElement(string $search) {: #assertseeelementstring-search }

`assertSee()`와 유사하지만, 기존 요소의 존재만 확인합니다. 특정 텍스트는 확인하지 않습니다:

```php
// Verify that an element with class 'notice' exists
$results->assertSeeElement('.notice');

// Verify that an element with id 'title' exists
$results->assertSeeElement('#title');
```

#### assertDontSeeElement(string $search) {: #assertdontseeelementstring-search }

`assertSee()`와 유사하지만, 존재하지 않는 요소만 확인합니다. 특정 텍스트는 확인하지 않습니다:

```php
// Verify that an element with id 'title' does NOT exist
$results->assertDontSeeElement('#title');
```

#### assertSeeLink(string $text, string $details = null) {: #assertseelinkstring-text-string-details-null }

태그 본문으로 `$text`와 일치하는 앵커 태그가 있는지 어설션합니다:

```php
// Verify that a link exists with 'Upgrade Account' as the text::
$results->assertSeeLink('Upgrade Account');

// Verify that a link exists with 'Upgrade Account' as the text, AND a class of 'upsell'
$results->assertSeeLink('Upgrade Account', '.upsell');
```

#### assertSeeInField(string $field, string $value = null) {: #assertseeinfieldstring-field-string-value-null }

이름과 값이 있는 입력 태그가 존재하는지 어설션합니다:

```php
// Verify that an input exists named 'user' with the value 'John Snow'
$results->assertSeeInField('user', 'John Snow');

// Verify a multi-dimensional input
$results->assertSeeInField('user[name]', 'John Snow');
```

### JSON 다루기 {: #working-with-json }

특히 API 메서드를 사용할 때 응답에 JSON이 포함되는 경우가 많습니다. 다음 메서드들을 사용하여 응답을 테스트할 수 있습니다.

#### getJSON() {: #getjson }

이 메서드는 응답 본문을 JSON 문자열로 반환합니다:

```php
/*
 * Response body is this:
 * ['foo' => 'bar']
 */

$json = $result->getJSON();
/*
 * $json is this:
 * {
 *     "foo": "bar"
 * }
`*/
```

이 메서드를 사용하여 `$response`가 실제로 JSON 콘텐츠를 포함하는지 확인할 수 있습니다:

```php
// Verify the response is JSON
$this->assertTrue($result->getJSON() !== false);
```

!!! note "참고"
    결과에서 JSON 문자열이 보기 좋게 들여쓰기(pretty-print)되어 출력된다는 점에 유의하십시오.

#### assertJSONFragment(array $fragment) {: #assertjsonfragmentarray-fragment }

`$fragment`가 JSON 응답 내에 존재하는지 어설션합니다. 전체 JSON 값과 일치할 필요는 없습니다.

```php
/*
 * Response body is this:
 * [
 *     'config' => ['key-a', 'key-b'],
 * ]
 */

// Is true
$result->assertJSONFragment(['config' => ['key-a']]);
```

#### assertJSONExact($test) {: #assertjsonexacttest }

`assertJSONFragment()`와 유사하지만, 전체 JSON 응답을 검사하여 정확한 일치를 보장합니다.

### XML 다루기 {: #working-with-xml }

#### getXML() {: #getxml }

애플리케이션이 XML을 반환하는 경우 이 메서드를 통해 가져올 수 있습니다.
