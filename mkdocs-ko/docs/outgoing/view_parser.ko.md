# 뷰 파서 {: #view-parser }

View Parser는 뷰 파일에 포함된 의사 변수에 대한 간단한 텍스트 대체를 수행할 수 있습니다. 간단한 변수나 변수 태그 쌍을 구문 분석할 수 있습니다.

의사 변수 이름이나 제어 구문은 다음과 같이 중괄호로 묶습니다:

```
<html>
<head>
    <title>{blog_title}</title>
</head>
<body>
    <h3>{blog_heading}</h3>

    {blog_entries}
        <h5>{title}</h5>
        <p>{body}</p>
    {/blog_entries}

</body>
</html>
```

이러한 변수는 실제 PHP 변수가 아니라 템플릿(뷰 파일)에서 PHP를 제거할 수 있는 일반 텍스트 표현입니다.

!!! note "참고"
    CodeIgniter에서는 보기 페이지에서 순수 PHP를 사용하면(예: [뷰 렌더러](view_renderer.md) 사용) 좀 더 빠르게 실행할 수 있으므로 이 클래스를 사용할 필요가 **없습니다**. 그러나 일부 개발자는 PHP 작업에 혼란을 느낄 것이라고 생각하는 디자이너와 작업하는 경우 특정 형태의 템플릿 엔진을 사용하는 것을 선호합니다.

## 뷰 파서 클래스 사용 {: #using-the-view-parser-class }

파서 클래스를 로드하는 가장 간단한 방법은 해당 서비스를 이용하는 것입니다:

```php
<?php

$parser = service('parser');
```

또는 `Parser` 클래스를 기본 렌더러로 사용하지 않는 경우 직접 인스턴스화할 수 있습니다:

```php
<?php

use CodeIgniter\View\Parser;

$parser = new Parser(config('View'));
```

그런 다음 제공되는 세 가지 표준 렌더링 방법인 `render()`, `setVar()`, `setData()` 중 하나를 사용할 수 있습니다. `setDelimiters()` 메소드를 통해 구분 기호를 직접 지정할 수도 있습니다.

!!! important "중요"
    `Parser`는 뷰 템플릿 안의 리터럴 PHP 태그를 실행하지 않고 이스케이프합니다. 다만 `{if ...}`와 `{elseif ...}` 태그 안의 표현식은 PHP로 평가됩니다. 템플릿 원본은 신뢰할 수 있는 코드로 취급하거나, 신뢰도가 낮은 사용자가 템플릿을 편집할 수 있는 경우 [조건문 제한](#restricting-conditionals)을 사용하세요.

### 그것이 하는 일 {: #what-it-does }

`Parser` 클래스는 애플리케이션의 뷰 경로에 저장된 템플릿을 처리합니다. 리터럴 PHP 태그는 지원되지 않습니다.

각 보기 매개변수(의사 변수라고 함)는 제공한 값 유형에 따라 대체를 트리거합니다. 의사 변수는 PHP 변수로 추출되지 않습니다. 대신 해당 값은 의사 변수 구문을 통해 액세스되며 해당 이름은 중괄호 안에서 참조됩니다.

Parser 클래스는 내부적으로 연관 배열을 사용하여 `render()` 메서드를 호출할 때까지 의사 변수 설정을 축적합니다. 이는 의사 변수 이름이 고유해야 함을 의미합니다. 그렇지 않으면 이후 매개변수 설정이 이전 매개변수 설정을 재정의합니다.

이는 스크립트 내부의 다양한 컨텍스트에 대한 이스케이프 매개변수 값에도 영향을 미칩니다. 이스케이프된 각 값에 고유한 매개변수 이름을 지정해야 합니다.

### 파서 템플릿 {: #parser-templates }

`render()` 메소드를 사용하여 다음과 같이 간단한 템플릿을 구문 분석(또는 렌더링)할 수 있습니다:

```php
<?php

$data = [
    'blog_title'   => 'My Blog Title',
    'blog_heading' => 'My Blog Heading',
];

return $parser->setData($data)->render('blog_template');
```

보기 매개변수는 템플릿에서 대체될 데이터의 연관 배열로 `setData()`에 전달됩니다.

위의 예에서 템플릿에는 `{blog_title}` 및 `{blog_heading}`의 두 가지 변수가 포함됩니다.

`render()`의 첫 번째 매개변수에는 템플릿 이름이 포함됩니다. 여기서 `blog_template`은 보기 템플릿 파일의 이름입니다.

!!! important "중요"
    파일 확장자를 생략하면 뷰는 .php 확장자로 끝날 것으로 예상됩니다.

### 파서 구성 옵션 {: #parser-configuration-options }

여러 옵션을 `render()` 또는 `renderString()` 메서드에 전달할 수 있습니다.

- `cache` - 보기 결과를 저장하는 시간(초)입니다. `renderString()`에서는 무시됩니다
- `cache_name` - 캐시된 보기 결과를 저장/검색하는 데 사용되는 ID입니다. 기본값은 뷰 경로입니다. `renderString()`에서는 무시됩니다
- `saveData` - 후속 호출을 위해 뷰 데이터 매개변수를 유지해야 하는 경우 true입니다. 기본값은 **true**입니다
- `cascadeData` - 의사 변수 설정을 중첩된 대체 항목에 전달해야 하는 경우 true입니다. 기본값은 **true**입니다
- `restrictConditionals` - 조건문에서 단순한 표현식만 허용하려면 true로 설정합니다. [조건문 제한하기](#restricting-conditionals)를 참조하세요. 기본값은 `Config\View::$restrictParserConditionals` 값(**false**)을 따릅니다

```php
<?php

return $parser->render('blog_template', [
    'cache'      => HOUR,
    'cache_name' => 'something_unique',
]);
```

## 대체 변형 {: #substitution-variations }

지원되는 대체 유형에는 단순, 반복, 중첩의 세 가지 유형이 있습니다. 대체는 의사 변수가 추가된 것과 동일한 순서로 수행됩니다.

파서가 수행하는 **간단한 대체**는 다음 예와 같이 해당 데이터 매개변수가 스칼라 또는 문자열 값을 갖는 의사 변수의 일대일 대체입니다:

```php
<?php

$template = '<head><title>{blog_title}</title></head>';
$data     = ['blog_title' => 'My ramblings'];

return $parser->setData($data)->renderString($template);
// Result: <head><title>My ramblings</title></head>
```

대체되는 값은 템플릿 코드가 아니라 데이터로 취급됩니다. 값 안에 Parser 구문이 있어도 그대로 출력되며, 이후 대체 과정에서 다시 처리되지 않습니다. 이는 변수 쌍(variable pair) 안에서 사용되는 값에도 동일하게 적용되며, 쌍 자체는 템플릿에 정의되어 있어야 합니다.

`Parser`는 중첩된 대체 또는 루핑에 사용되는 "변수 쌍"과 조건부 대체를 위한 일부 고급 구성을 사용하여 훨씬 더 많은 대체를 수행합니다.

파서가 실행되면 일반적으로:

- 조건부 대체 처리
- 중첩/루핑 대체 처리
- 나머지 단일 대체 처리

### 루프 대체 {: #loop-substitutions }

루프 대체는 의사 변수의 값이 행 설정 배열과 같은 순차적 배열의 배열일 때 발생합니다.

위의 예제 코드를 사용하면 간단한 변수를 바꿀 수 있습니다. 전체 변수 블록을 반복하고 각 반복에 새 값이 포함되도록 하려면 어떻게 해야 합니까? 페이지 상단에 표시된 템플릿 예를 고려해 보세요:

```
<html>
<head>
    <title>{blog_title}</title>
</head>
<body>
    <h3>{blog_heading}</h3>

    {blog_entries}
        <h5>{title}</h5>
        <p>{body}</p>
    {/blog_entries}

</body>
</html>
```

위 코드에서는 변수 쌍(`{blog_entries}` data... `{/blog_entries}`)을 볼 수 있습니다. 이와 같은 경우 이러한 쌍 사이의 전체 데이터 청크는 매개변수 배열의 "blog_entries" 요소에 있는 행 수에 따라 여러 번 반복됩니다.

변수 쌍 구문 분석은 단일 변수 구문 분석을 위해 위에 표시된 동일한 코드를 사용하여 수행됩니다. 단, 변수 쌍 데이터에 해당하는 다차원 배열을 추가한다는 점만 다릅니다. 다음 예를 고려하십시오:

```php
<?php

$data = [
    'blog_title'   => 'My Blog Title',
    'blog_heading' => 'My Blog Heading',
    'blog_entries' => [
        ['title' => 'Title 1', 'body' => 'Body 1'],
        ['title' => 'Title 2', 'body' => 'Body 2'],
        ['title' => 'Title 3', 'body' => 'Body 3'],
        ['title' => 'Title 4', 'body' => 'Body 4'],
        ['title' => 'Title 5', 'body' => 'Body 5'],
    ],
];

return $parser->setData($data)->render('blog_template');
```

의사 변수 `blog_entries`의 값은 연관 배열의 순차적 배열입니다. 외부 레벨에는 중첩된 각 "행"과 연관된 키가 없습니다.

"쌍" 데이터가 이미 다차원 배열인 데이터베이스 결과에서 나오는 경우 간단히 데이터베이스 `getResultArray()` 메서드를 사용할 수 있습니다:

```php
<?php

$query = $db->query('SELECT * FROM blog');

$data = [
    'blog_title'   => 'My Blog Title',
    'blog_heading' => 'My Blog Heading',
    'blog_entries' => $query->getResultArray(),
];

return $parser->setData($data)->render('blog_template');
```

루프하려는 배열에 배열 대신 개체가 포함되어 있으면 파서는 먼저 개체에서 `toArray()` 메서드를 찾습니다. 존재하는 경우 해당 메서드가 호출되고 결과 배열은 위에서 설명한 대로 반복됩니다. `toArray()` 메서드가 없으면 개체는 배열로 캐스팅됩니다. 공개 속성은 이름으로 사용할 수 있으며, 공개되지 않은 속성은 배열 키에 가시성(visibility)에 따른 접두사가 붙습니다.

이는 구성된 캐스트와 데이터 매핑이 적용된 속성을 반환하는 `toArray()` 메서드를 가진 Entity 클래스에 특히 유용합니다.

### 중첩된 대체 {: #nested-substitutions }

중첩된 대체는 의사 변수의 값이 데이터베이스의 레코드와 같은 값의 연관 배열인 경우 발생합니다:

```php
<?php

$data = [
    'blog_title'   => 'My Blog Title',
    'blog_heading' => 'My Blog Heading',
    'blog_entries' => [
        [
            'title' => 'Title 1',
            'body'  => 'Body 1',
        ],
    ],
];

return $parser->setData($data)->render('blog_template');
```

의사 변수 `blog_entries`의 값은 연관 배열입니다. 내부에 정의된 키/값 쌍은 해당 변수에 대한 변수 쌍 루프 내부에 노출됩니다.

위 예제에서 작동할 수 있는 **blog_template.php**:

```
<h1>{blog_title} - {blog_heading}</h1>
{blog_entries}
    <div>
        <h2>{title}</h2>
        <p>{body}</p>
    </div>
{/blog_entries}
```

`blog_entries` 범위 내에서 다른 의사 변수에 액세스하려면 `cascadeData` 옵션이 true로 설정되어 있는지 확인하세요.

### 주석 {: #comments }

주석을 `{#  #}` 기호로 묶어 구문 분석 중에 무시되고 제거될 주석을 템플릿에 배치할 수 있습니다.

```
{# This comment is removed during parsing. #}
{blog_entry}
    <div>
        <h2>{title}</h2>
        <p>{body}</p>
    </div>
{/blog_entry}
```

### 계단식 데이터 {: #cascading-data }

중첩 및 루프 대체를 모두 사용하면 데이터 쌍을 내부 대체에 계단식으로 연결할 수 있는 옵션이 있습니다.

다음 예는 계단식의 영향을 받지 않습니다:

```php
<?php

$template = '{name} lives in {locations}{city} on {planet}{/locations}.';

$data = [
    'name'      => 'George',
    'locations' => [
        ['city' => 'Red City', 'planet' => 'Mars'],
    ],
];

return $parser->setData($data)->renderString($template);
// Result: George lives in Red City on Mars.
```

이 예는 계단식 설정에 따라 다른 결과를 제공합니다:

```php
<?php

$template = '{locations}{name} lives in {city} on {planet}{/locations}.';

$data = [
    'name'      => 'George',
    'locations' => [
        ['city' => 'Red City', 'planet' => 'Mars'],
    ],
];

return $parser->setData($data)->renderString($template, ['cascadeData' => false]);
// Result: {name} lives in Red City on Mars.

// or

return $parser->setData($data)->renderString($template, ['cascadeData' => true]);
// Result: George lives in Red City on Mars.
```

### 구문 분석 방지 {: #preventing-parsing }

`{noparse}` `{/noparse}` 태그 쌍을 사용하여 구문 분석되지 않을 페이지 부분을 지정할 수 있습니다. 이 섹션의 모든 내용은 대괄호 사이의 마크업에서 변수 대체, 반복 등이 발생하지 않고 그대로 유지됩니다.

```
{noparse}
    <h1>Untouched Code</h1>
{/noparse}
```

### 조건부 논리 {: #conditional-logic }

Parser 클래스는 `if`, `else`, `elseif` 구문을 처리하기 위한 몇 가지 기본 조건을 지원합니다. 모든 `if` 블록은 `endif` 태그로 닫아야 합니다:

```
{if $role=='admin'}
    <h1>Welcome, Admin!</h1>
{endif}
```

이 간단한 블록은 구문 분석 중에 다음으로 변환됩니다:

```php
<?php if ($role === 'admin'): ?>
    <h1>Welcome, Admin!</h1>
<?php endif ?>
```

if 문 내에서 사용되는 모든 변수는 이전에 동일한 이름으로 설정되어 있어야 합니다. 그 외에는 표준 PHP 조건문과 정확히 동일하게 취급되며, 모든 표준 PHP 규칙이 여기에 적용됩니다. 평소처럼 `==`, `===`, `!==`, `<`, `>` 등의 비교 연산자를 사용할 수 있습니다.

```
{if $role=='admin'}
    <h1>Welcome, Admin</h1>
{elseif $role=='moderator'}
    <h1>Welcome, Moderator</h1>
{else}
    <h1>Welcome, User</h1>
{endif}
```

`setData()`를 통해 전달된 값은 신뢰할 수 있는 템플릿에서 조건문을 제어할 수 있습니다:

```php
<?php

$parser->setData(['role' => $userData['role']]);

echo $parser->renderString('{if $role === "admin"}Admin{endif}');
```

`$role`의 값은 조건문에 의해 검사될 뿐, PHP 소스로 파싱되지 않습니다.

!!! warning "경고"
    조건문은 `eval()`을 사용해 PHP 표현식으로 평가됩니다. 템플릿 원본을 편집할 수 있는 사람은 누구나 `{if ...}`나 `{elseif ...}` 태그를 통해 PHP 코드를 실행할 수 있습니다. 리터럴 PHP 태그를 이스케이프한다고 해서 신뢰할 수 없는 템플릿을 안전하게 렌더링할 수 있는 것은 아닙니다. 애플리케이션에서 작성하는 이메일 템플릿처럼 신뢰도가 낮은 사용자가 템플릿을 편집할 수 있는 경우 [제한된 조건문](#restricting-conditionals)을 활성화하세요.

#### 조건문 제한하기 {: #restricting-conditionals }

!!! success "버전 4.7.5부터 사용 가능"

조건문은 기본적으로 제한되지 않습니다. 신뢰도가 낮은 사용자가 템플릿 원본을 편집할 수 있는 경우에는 항상 제한 기능을 활성화하세요. 제한이 활성화되면 조건문에는 다음만 포함될 수 있습니다:

- `$this`를 제외한 변수
- 문자열 및 숫자 리터럴, 그리고 `true`, `false`, `null`
- 산술 연산자 `+`, `-`, `*`, `/`, `%`, `**` (단항 `+`와 `-` 포함)
- 비교 연산자 `==`, `!=`, `<>`, `===`, `!==`, `<`, `>`, `<=`, `>=`
- 논리 연산자 `&&`, `||`, `and`, `or`, `!`
- 그룹화를 위한 괄호

예를 들어 `{if $vip}`, `{if $role == 'admin'}`, `{if $total > 100 && ($country == 'GB' || !$guest)}`는 허용됩니다. `{if $balance < -10}`이나 `{if $total + 5 >= 100}`처럼 음수나 단순 산술 연산도 허용됩니다. 그 외의 것들 - 함수 호출, 상수, 프로퍼티·배열 접근, 할당, 문자열 연결, 문자열 보간 등 - 은 템플릿이 평가되기 전에 `ViewException`을 발생시킵니다.

호출 한 번에 대해서만 조건문을 제한하려면 `restrictConditionals` 옵션을 전달하세요:

```php
<?php

$html = $parser->setData(['first_name' => $user->first_name])
    ->renderString($emailTemplate, ['restrictConditionals' => true]);
```

기본적으로 조건문을 제한하려면 **app/Config/View.php**에서 `$restrictParserConditionals`를 `true`로 설정하세요:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    // ...

    public bool $restrictParserConditionals = true;

    // ...
}
```

이후 신뢰할 수 있는 템플릿에 한해 완전한 PHP 조건문을 허용할 수 있습니다:

```php
<?php

return $parser->render('dashboard', ['restrictConditionals' => false]);
```

플러그인이나 필터가 동일한 Parser 인스턴스를 사용해 다른 템플릿을 렌더링하면, 중첩된 렌더링은 활성화된 제한을 그대로 물려받습니다. `restrictConditionals`를 `false`로 지정하더라도 바깥쪽 렌더링의 제한을 해제할 수는 없습니다. 제한 상태는 렌더링이 끝나거나 예외가 발생하면 이전 상태로 복원되므로, 이후의 독립적인 렌더링에는 영향을 주지 않습니다.

!!! note "참고"
    조건문 제한은 `{if ...}`와 `{elseif ...}` 태그에만 적용됩니다. 신뢰도가 낮은 템플릿의 의사 변수(pseudo-variable)는 여전히 모든 뷰 데이터를 참조할 수 있고, `{! !}` 태그는 이스케이프 없이 데이터를 출력합니다. 템플릿 작성자가 봐도 되는 데이터만 전달하세요.

#### 조건부 구분 기호 변경 {: #changing-the-conditional-delimiters }

템플릿에 다음과 같은 JavaScript 코드가 있는 경우 조건문으로 해석될 수 있는 문자열이 있기 때문에 파서는 구문 오류를 발생시킵니다:

```
<script type="text/javascript">
    var f = function() {
        if (hasAlert) {
            alert('{message}');
        }
    }
</script>
```

이 경우 잘못된 해석을 피하기 위해 `setConditionalDelimiters()` 메서드를 사용하여 조건문의 구분 기호를 변경할 수 있습니다:

```php
<?php

$parser->setConditionalDelimiters('{%', '%}');
```

이 경우 템플릿에 다음과 같이 코드를 작성합니다:

```
{% if $role=='admin' %}
    <h1>Welcome, Admin</h1>
{% else %}
    <h1>Welcome, User</h1>
{% endif %}
```

### 데이터 이스케이프 {: #escaping-data }

필터가 없는 변수 대체는 페이지에 대한 XSS 공격을 방지하기 위해 기본적으로 이스케이프됩니다. CodeIgniter의 `esc()` 메서드는 `html`, `attr`, `css` 등 여러 컨텍스트를 지원합니다. 컨텍스트를 지정하지 않으면 Parser는 `html`을 사용합니다. `esc` 필터로 컨텍스트를 지정할 수 있습니다:

```
{ user_styles | esc(css) }
<a href="{ user_link | esc(attr) }">{ title }</a>
```

`setData()`에 제공된 이스케이프 컨텍스트는 해당 호출의 값에 적용됩니다. `setData()` 또는 `setVar()`를 통해 컨텍스트 없이 값을 바꾸면 필터가 없는 대체에 대해 기본 HTML 이스케이프가 복원됩니다. 동일한 변수 이름에 대해 이전의 `raw` 또는 다른 컨텍스트를 물려받지 않습니다. 최상위 값에 지정된 `raw` 컨텍스트는 루프 행 내부에서 동일한 이름을 가진 값의 이스케이프를 비활성화하지 않습니다.

`$saveData = true`로 데이터가 유지되면 해당 이스케이프 컨텍스트도 함께 유지됩니다. `$saveData = false`로 사용된 임시 컨텍스트는 일반적으로 폐기되므로 이전에 저장된 데이터는 자신의 컨텍스트를 유지합니다. `resetData()`를 호출하면 저장된 데이터와 저장된 모든 이스케이프 컨텍스트가 지워집니다. 대기 중인 데이터는 보존되며 필터가 없는 대체에 대해 기본 HTML 이스케이프를 사용합니다.

대체 시 필터를 하나 이상 사용하면, Parser는 `esc` 필터를 자동으로 추가하지 않습니다. 이는 `setData()`나 `setVar()`로 컨텍스트를 지정한 경우에도 마찬가지입니다. 신뢰할 수 없는 데이터를 필터링할 때는 `esc`를 명시적으로 추가하세요. 필터는 왼쪽에서 오른쪽 순서로 실행되므로 위치가 중요합니다:

```
{ title|capitalize|esc }
{ body|esc|nl2br }
```

두 번째 예시에서는 `nl2br`이 HTML `<br>` 태그를 추가하기 전에 `esc`가 입력을 이스케이프합니다. `nl2br` 이후에 이스케이프하면 그 태그들이 텍스트로 그대로 표시됩니다. 알 수 없는 필터 이름은 무시되지만, 그래도 자동 이스케이프는 막아버리므로 필터 이름을 주의 깊게 확인하세요.

필터가 없는 대체에서 자동 이스케이프를 비활성화하려면, 구분 기호에 느낌표를 추가하세요:

```
{! unescaped_var !}
```

### 필터 {: #filters }

단일 변수 대체에는 하나 이상의 필터가 적용되어 표시 방식을 수정할 수 있습니다. 이는 출력을 크게 변경하려는 것이 아니라 동일한 변수 데이터를 다른 프레젠테이션으로 재사용하는 방법을 제공합니다. 위에서 설명한 `esc` 필터는 한 가지 예입니다. 날짜는 또 다른 일반적인 사용 사례로, 동일한 페이지의 여러 섹션에서 동일한 데이터의 형식을 다르게 지정해야 할 수 있습니다.

필터는 의사 변수 이름 뒤에 오는 명령이며 파이프 기호 `|`로 구분됩니다:

```
// -55 is displayed as 55
{ value|abs }
```

필터가 인수를 취하는 경우 쉼표로 구분하고 괄호로 묶어야 합니다:

```
{ created_at|date(Y-m-d) }
```

여러 필터를 함께 연결하여 값에 적용할 수 있습니다. 왼쪽부터 오른쪽까지 순서대로 처리됩니다:

```
{ created_at|date_modify(+5 days)|date(Y-m-d) }
```

#### 제공되는 필터 {: #provided-filters }

파서를 사용할 때 다음 필터를 사용할 수 있습니다:

| 필터 | 인수 | 설명 | 예 |
|----|----|----|----|
| abs |  | 숫자의 절대값을 표시합니다. | `{ v|abs }` |
| capitalize |  | 문자열을 문장 케이스로 표시합니다: 모두 소문자이고 첫 글자만 대문자입니다. | `{ v|capitalize }` |
| date | format (Y-m-d) | PHP **date** 호환 형식 문자열입니다. | `{ v|date(Y-m-d) }` |
| date_modify | 더하거나 뺄 값 | `+5 day` 또는 `-1 week`과 같이 날짜를 수정하기 위한 **strtotime** 호환 문자열입니다. | `{ v|date_modify(+1 day) }` |
| default | 기본값 | 변수가 [empty()](https://www.php.net/manual/en/function.empty.php)인 경우 기본값을 표시합니다. | `{ v|default(just in case) }` |
| esc | html, attr, css, js | 데이터를 이스케이프할 컨텍스트를 지정합니다. | `{ v|esc(attr) }` |
| excerpt | phrase, radius | 주어진 구문에서 단어 반경 내의 텍스트를 반환합니다. **excerpt** 도우미 함수와 동일합니다. | `{ v|excerpt(green giant, 20) }` |
| highlight | phrase | `<mark></mark>` 태그를 사용하여 텍스트 내에서 특정 문구를 강조 표시합니다. | `{ v|highlight(view parser) }` |
| highlight_code |  | HTML/CSS로 코드 샘플을 강조 표시합니다. | `{ v|highlight_code }` |
| limit_chars | limit | 문자 수를 $limit으로 제한합니다. | `{ v|limit_chars(100) }` |
| limit_words | limit | 단어 수를 $limit으로 제한합니다. | `{ v|limit_words(20) }` |
| local_currency | currency, locale, fraction | 통화의 현지화된 버전을 표시합니다. "currency" 값은 3자리 ISO 4217 통화 코드입니다. | `{ v|local_currency(EUR,en_US) }` |
| local_number | type, precision, locale | 숫자의 현지화된 버전을 표시합니다. "type"은 decimal, currency, percent, scientific, spellout, ordinal, duration 중 하나일 수 있습니다. | `{ v|local_number(decimal,2,en_US) }` |
| lower |  | 문자열을 소문자로 변환합니다. | `{ v|lower }` |
| nl2br |  | 모든 개행 문자(`\n`)를 HTML `<br/>` 태그로 바꿉니다. | `{ v|nl2br }` |
| number_format | places | 파서 내에서 사용할 수 있도록 PHP **number_format** 함수를 래핑합니다. | `{ v|number_format(3) }` |
| prose |  | 텍스트 본문을 가져와서 **auto_typography()** 메서드를 사용하여 더 보기 좋고 읽기 쉬운 산문으로 바꿉니다. | `{ v|prose }` |
| round | places, type | 숫자를 지정된 위치로 반올림합니다. 대신 **ceil** 및 **floor** 유형을 전달하여 해당 함수를 사용할 수 있습니다. | `{ v|round(3) }` `{ v|round(ceil) }` |
| strip_tags | allowed chars | PHP **strip_tags**를 래핑합니다. 허용된 태그 문자열을 허용할 수 있습니다. | `{ v|strip_tags(<br>) }` |
| title |  | 문자열의 "title case" 버전을 모두 소문자로 표시하고 각 단어는 대문자로 표시합니다. | `{ v|title }` |
| upper |  | 문자열을 모두 대문자로 표시합니다. | `{ v|upper }` |

"local_number" 필터와 관련된 자세한 내용은 [PHP's NumberFormatter](https://www.php.net/manual/en/numberformatter.create.php)를 참조하세요.

#### 맞춤 필터 {: #custom-filters }

**app/Config/View.php**를 편집하고 `$filters` 배열에 새 항목을 추가하여 자신만의 필터를 쉽게 만들 수 있습니다. 각 키는 뷰에서 필터가 호출되는 이름이며 해당 값은 호출 가능한 유효한 PHP입니다:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    public $filters = [
        'foo'        => '\Some\Class::methodName',
        'str_repeat' => 'str_repeat', // native php function
    ];

    // ...
}
```

클로저(Closure)도 지원됩니다. **app/Config/View.php**에서 클로저를 설정할 때는 생성자에서 할당하세요.

### 파서 플러그인 {: #parser-plugins }

플러그인을 사용하면 파서를 확장하여 각 프로젝트에 대한 사용자 정의 기능을 추가할 수 있습니다. PHP 호출이 가능하므로 구현이 매우 간단합니다. 템플릿 내에서 플러그인은 `{+ +}` 태그로 지정됩니다:

```
{+ foo +} inner content {+ /foo +}
```

이 예에서는 **foo**라는 플러그인을 보여줍니다. 여는 태그와 닫는 태그 사이의 모든 내용을 조작할 수 있습니다. 이 예에서는 "inner content"라는 텍스트로 작업할 수 있습니다. 플러그인은 의사 변수 교체가 발생하기 전에 처리됩니다.

내장 플러그인의 출력은 렌더링된 데이터로 취급됩니다. 그 출력 안에 Parser 구문이 있어도 이후의 플러그인이나 변수 대체 과정에서 다시 처리되지 않습니다. 커스텀 플러그인은 여전히 추가 처리를 위한 템플릿 코드를 반환할 수 있지만, 신뢰할 수 없는 데이터를 Parser 구문으로 끌어들여서는 안 됩니다.

플러그인은 위에 표시된 것처럼 태그 쌍으로 구성되는 경우가 많지만 닫는 태그 없이 단일 태그일 수도 있습니다:

```
{+ foo +}
```

여는 태그에는 플러그인 작동 방식을 사용자 정의할 수 있는 매개변수도 포함될 수 있습니다. 매개변수는 키/값 쌍으로 표시됩니다:

```
{+ foo bar=2 baz="x y" +}
```

매개변수는 단일 값일 수도 있습니다:

```
{+ include somefile.php +}
```

#### 제공되는 플러그인 {: #provided-plugins }

파서를 사용할 때 다음 플러그인을 사용할 수 있습니다:

| 플러그인 | 인수 | 설명 | 예 |
|----|----|----|----|
| current_url |  | current_url 도우미 함수의 별칭입니다. | `{+ current_url +}` |
| previous_url |  | previous_url 도우미 함수의 별칭입니다. | `{+ previous_url +}` |
| siteURL |  | site_url 도우미 함수의 별칭입니다. | `{+ siteURL "login" +}` |
| mailto | email, title, attributes | mailto 도우미 함수의 별칭입니다. | `{+ mailto email=foo@example.com title="Stranger Things" +}` |
| safe_mailto | email, title, attributes | safe_mailto 도우미 함수의 별칭입니다. | `{+ safe_mailto email=foo@example.com title="Stranger Things" +}` |
| lang | language string | lang 도우미 함수의 별칭입니다. | `{+ lang number.terabyteAbbr +}` |
| validation_errors | fieldname(optional) | 필드에 대한 오류 문자열(지정된 경우) 또는 모든 유효성 검사 오류를 반환합니다. | `{+ validation_errors +} , {+ validation_errors field="email" +}` |
| route | route name | route_to 도우미 함수의 별칭입니다. | `{+ route "login" +}` |
| csp_script_nonce |  | csp_script_nonce 도우미 함수의 별칭입니다. | `{+ csp_script_nonce +}` |
| csp_style_nonce |  | csp_style_nonce 도우미 함수의 별칭입니다. | `{+ csp_style_nonce +}` |

#### 플러그인 등록 {: #registering-a-plugin }

가장 간단하게 새 플러그인을 등록하고 사용할 준비를 하기 위해 해야 할 일은 해당 플러그인을 **app/Config/View.php**의 `$plugins` 배열 아래에 추가하는 것뿐입니다. 키는 템플릿 파일 내에서 사용되는 플러그인의 이름입니다. 값은 정적 클래스 메서드를 포함하여 유효한 PHP 호출 가능 항목입니다:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    public $plugins = [
        'foo' => '\Some\Class::methodName',
    ];

    // ...
}
```

클로저를 사용할 수도 있지만 이는 구성 파일의 생성자에서만 정의할 수 있습니다:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    public $plugins = [];

    public function __construct()
    {
        $this->plugins['bar'] = static fn (array $params = []) => $params[0] ?? '';

        parent::__construct();
    }

    // ...
}
```

호출 가능 항목이 자체적으로 존재하는 경우 열기/닫기 태그가 아닌 단일 태그로 처리됩니다. 이는 플러그인의 반환 값으로 대체됩니다:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    public $plugins = [
        'foo' => '\Some\Class::methodName',
    ];

    // ...
}

/*
 * Tag is replaced by the return value of Some\Class::methodName() static function.
 * {+ foo +}
 */
```

콜러블이 배열로 래핑된 경우 태그 사이의 모든 콘텐츠에 대해 작동할 수 있는 열기/닫기 태그 쌍으로 처리됩니다:

```php
<?php

namespace Config;

use CodeIgniter\Config\View as BaseView;

class View extends BaseView
{
    public $plugins = [
        'foo' => ['\Some\Class::methodName'],
    ];

    // ...
}

// {+ foo +} inner content {+ /foo +}
```

## 사용법 참고 사항 {: #usage-notes }

템플릿에서 참조되지 않는 대체 매개변수를 포함하면 해당 매개변수는 무시됩니다:

```php
<?php

$template = 'Hello, {firstname} {lastname}';
$data     = [
    'title'     => 'Mr',
    'firstname' => 'John',
    'lastname'  => 'Doe',
];

return $parser->setData($data)->renderString($template);
// Result: Hello, John Doe
```

템플릿에서 참조되는 대체 매개변수를 포함하지 않으면 원래 의사 변수가 결과에 표시됩니다:

```php
<?php

$template = 'Hello, {firstname} {initials} {lastname}';
$data     = [
    'title'     => 'Mr',
    'firstname' => 'John',
    'lastname'  => 'Doe',
];

return $parser->setData($data)->renderString($template);
// Result: Hello, John {initials} Doe
```

배열이 예상될 때(예: 변수 쌍의 경우) 문자열 대체 매개변수를 제공하는 경우 여는 변수 쌍 태그에 대한 대체가 수행되지만 닫는 변수 쌍 태그는 제대로 렌더링되지 않습니다:

```php
<?php

$template = 'Hello, {firstname} {lastname} ({degrees}{degree} {/degrees})';
$data     = [
    'degrees'   => 'Mr',
    'firstname' => 'John',
    'lastname'  => 'Doe',
    'titles'    => [
        ['degree' => 'BSc'],
        ['degree' => 'PhD'],
    ],
];

return $parser->setData($data)->renderString($template);
// Result: Hello, John Doe (Mr{degree} {/degrees})
```

### 조각 보기 {: #view-fragments }

뷰에서 반복 효과를 얻기 위해 변수 쌍을 사용할 필요는 없습니다. 변수 쌍 내부에 있는 항목에 대해 뷰 조각을 사용하고 뷰 대신 컨트롤러에서 반복을 제어하는 것이 가능합니다.

뷰에서 반복이 제어되는 예:

```
$template = '<ul>{menuitems}
    <li><a href="{link}">{title}</a></li>
{/menuitems}</ul>';

$data = [
    'menuitems' => [
        ['title' => 'First Link', 'link' => '/first'],
        ['title' => 'Second Link', 'link' => '/second'],
    ]
];

return $parser->setData($data)->renderString($template);
```

결과:

```
<ul>
    <li><a href="/first">First Link</a></li>
    <li><a href="/second">Second Link</a></li>
</ul>
```

뷰 조각을 사용하여 컨트롤러에서 반복을 제어하는 예:

```php
<?php

$temp      = '';
$template1 = '<li><a href="{link}">{title}</a></li>';
$data1     = [
    ['title' => 'First Link', 'link' => '/first'],
    ['title' => 'Second Link', 'link' => '/second'],
];

foreach ($data1 as $menuItem) {
    $temp .= $parser->setData($menuItem)->renderString($template1);
}

$template2 = '<ul>{menuitems}</ul>';
$data      = [
    'menuitems' => $temp,
];

return $parser->setData($data)->renderString($template2);
```

결과:

```
<ul>
    <li><a href="/first">First Link</a></li>
    <li><a href="/second">Second Link</a></li>
</ul>
```

## 클래스 레퍼런스 {: #class-reference }

## CodeIgniter\View {: #codeigniterview }

### Parser {: #parser }

#### render($view[, $options[, $saveData]]) {: #renderview-options-savedata }

- **매개변수**  
    - **$view** `string` 뷰 소스의 파일 이름
    - **$options** `array` 키/값 쌍으로 구성된 옵션 배열
    - **$saveData** `boolean` true인 경우 다른 호출에 사용할 데이터를 저장하고, false인 경우 뷰를 렌더링한 후 데이터를 정리합니다.

- **반환값**: 선택한 뷰에 대해 렌더링된 텍스트

- **반환 타입**: `string`

파일 이름과 이미 설정된 데이터를 기반으로 출력을 작성합니다:

```php
<?php

return $parser->render('myview');
```

지원되는 옵션:

- `cache` - 보기 결과를 저장하는 시간(초)
- `cache_name` - 캐시된 보기 결과를 저장/검색하는 데 사용되는 ID입니다. 기본값은 뷰 경로입니다
- `cascadeData` - 중첩 또는 루프 대체가 발생할 때 적용되는 데이터 쌍을 전파해야 하는 경우 true
- `saveData` - 후속 호출을 위해 뷰 데이터 매개변수를 유지해야 하는 경우 true

조건부 대체가 먼저 수행된 다음 각 데이터 쌍에 대해 나머지 대체가 수행됩니다.

#### renderString($template[, $options[, $saveData]]) {: #renderstringtemplate-options-savedata }

- **매개변수**  
    - **$template** `string` 문자열로 제공되는 신뢰할 수 있는 뷰 원본
    - **$options** `array` 키/값 쌍으로 구성된 옵션 배열
    - **$saveData** `boolean` true인 경우 다른 호출에 사용할 데이터를 저장하고, false인 경우 뷰를 렌더링한 후 데이터를 정리합니다.

- **반환값**: 선택한 뷰에 대해 렌더링된 텍스트

- **반환 타입**: `string`

제공된 템플릿 소스와 이미 설정된 데이터를 기반으로 출력을 작성합니다:

```php
<?php

return $parser->renderString('<ul><li>Item 1</li><li>Item 2</li></ul>');
```

사용자가 제공한 콘텐츠로 템플릿 원본을 구성하지 마세요. 대신 `setData()`를 통해 데이터로 전달하거나, 사용자가 템플릿을 편집하도록 할 경우 [조건문 제한](#restricting-conditionals)을 사용하세요:

```php
<?php

// Unsafe: $name becomes part of the template source.
echo $parser->renderString('Hello ' . $name);

// Safe: $name is passed as data.
echo $parser->setData(['name' => $name])->renderString('Hello {name}');
```

지원되는 옵션 및 동작은 위와 같습니다.

#### setData([$data[, $context = null]]) {: #setdatadata-context-null }

- **매개변수**  
    - **$data** `array` 키/값 쌍으로 된 뷰 데이터 문자열 배열
    - **$context** `string` 데이터 이스케이프에 사용할 컨텍스트입니다.

- **반환값**: 메소드 체이닝을 위한 렌더러

- **반환 타입**: `CodeIgniter\View\RendererInterface`

여러 뷰 데이터를 한 번에 설정합니다:

```php
<?php

$parser->setData(['name' => 'George', 'position' => 'Boss']);
```

지원되는 이스케이프 컨텍스트: html, css, js, url, attr 또는 raw. 'raw'인 경우 이스케이프가 발생하지 않습니다.

#### setVar($name[, $value = null[, $context = null]]) {: #setvarname-value-null-context-null }

- **매개변수**  
    - **$name** `string` 뷰 데이터 변수의 이름
    - **$value** `mixed` 이 뷰 데이터의 값
    - **$context** `string` 데이터 이스케이프에 사용할 컨텍스트입니다.

- **반환값**: 메소드 체이닝을 위한 렌더러

- **반환 타입**: `CodeIgniter\View\RendererInterface`

단일 뷰 데이터를 설정합니다:

```php
<?php

$parser->setVar('name', 'Joe', 'html');
```

지원되는 이스케이프 컨텍스트: html, css, js, url, attr 또는 raw. 'raw'인 경우 이스케이프가 발생하지 않습니다.

#### setDelimiters($leftDelimiter = '{', $rightDelimiter = '}') {: #setdelimitersleftdelimiter-rightdelimiter }

- **매개변수**  
    - **$leftDelimiter** `string` 대체 필드의 왼쪽 구분 기호
    - **$rightDelimiter** `string` 대체 필드의 오른쪽 구분 기호

- **반환값**: 메소드 체이닝을 위한 렌더러

- **반환 타입**: `CodeIgniter\View\RendererInterface`

대체 필드 구분 기호를 재정의합니다:

```php
<?php

$parser->setDelimiters('[', ']');
```

#### setConditionalDelimiters($leftDelimiter = '{', $rightDelimiter = '}') {: #setconditionaldelimitersleftdelimiter-rightdelimiter }

- **매개변수**  
    - **$leftDelimiter** `string` 조건문의 왼쪽 구분 기호
    - **$rightDelimiter** `string` 조건문의 오른쪽 구분 기호

- **반환값**: 메소드 체이닝을 위한 렌더러

- **반환 타입**: `CodeIgniter\View\RendererInterface`

조건부 구분 기호를 재정의합니다:

```php
<?php

$parser->setConditionalDelimiters('{%', '%}');
```
