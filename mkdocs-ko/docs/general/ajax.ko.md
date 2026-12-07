# AJAX 요청 {: #ajax-requests }

`IncomingRequest::isAJAX()` 메서드는 요청이 XHR인지 일반 요청인지 판단하기 위해 `X-Requested-With` 헤더를 사용합니다. 그러나 `fetch`와 같은 최신 JavaScript API는 더 이상 기본적으로 이 헤더를 전송하지 않으므로, 추가 설정 없이는 `IncomingRequest::isAJAX()`의 신뢰성이 낮아집니다.

이 문제를 해결하려면 요청 헤더를 수동으로 정의하여 서버가 해당 요청을 XHR로 식별할 수 있도록 하세요.

다음은 Fetch API와 다른 JavaScript 라이브러리에서 `X-Requested-With` 헤더를 전송하는 일반적인 방법입니다.

## Fetch API {: #fetch-api }

```javascript
fetch(url, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "X-Requested-With": "XMLHttpRequest"
    }
});
```

## Axios {: #axios }

Axios는 기본적으로 `X-Requested-With` 헤더를 포함하지 않습니다. 전역으로 추가하려면 다음과 같이 하세요:

```javascript
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
```

전역 기본값을 피하려면 대신 Axios 인스턴스를 만드세요:

```javascript
const api = axios.create({
    headers: {
        'X-Requested-With': 'XMLHttpRequest'
    }
});
```

### Vue.js {: #vuejs }

Vue는 특정 HTTP 클라이언트를 요구하지 않습니다. Vue 앱에서 Axios를 사용한다면 앱 초기화 중이나 공유 API 모듈에서 Axios를 한 번만 설정하고, 그 설정을 전체 앱에서 재사용하세요.

### React {: #react }

React는 내장 HTTP 클라이언트를 제공하지 않습니다. React 앱에서 Axios를 사용한다면 위의 공유 Axios 설정을 재사용하거나, 필요할 때 개별 요청에 대해 헤더를 설정하세요:

```javascript
axios.get('your url', {
    headers: {
        'X-Requested-With': 'XMLHttpRequest'
    }
})
```

## jQuery {: #jquery }

jQuery 같은 라이브러리에서는 이 헤더 전송을 명시적으로 지정할 필요가 없습니다. [공식 문서](https://api.jquery.com/jquery.ajax/)에 따르면 `$.ajax()`의 모든 요청에서 이 헤더는 표준으로 전송되기 때문입니다. 그래도 안전하게 명시적으로 전송하고 싶다면 다음과 같이 하세요:

```javascript
$.ajax({
    url: "your url",
    headers: {'X-Requested-With': 'XMLHttpRequest'}
});
```

## htmx {: #htmx }

[ajax-header](https://github.com/bigskysoftware/htmx-extensions/blob/main/src/ajax-header/README.md) 확장을 사용할 수 있습니다.

```html
<body hx-ext="ajax-header">
...
</body>
```

또는 `hx-headers`를 사용해 헤더를 수동으로 설정할 수 있습니다:

```html
<button
    hx-post="/your-url"
    hx-headers='{"X-Requested-With": "XMLHttpRequest"}'>
    Send Request
</button>
```
