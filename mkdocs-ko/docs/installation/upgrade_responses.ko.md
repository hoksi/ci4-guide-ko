# Output 클래스 업그레이드 {: #upgrade-output-class }

## 문서 {: #documentation }

- [Output 클래스 문서 CodeIgniter 3.x](http://codeigniter.com/userguide3/libraries/output.html)
- [HTTP 응답 문서 CodeIgniter 4.x](../outgoing/response.md)

## 변경된 사항 {: #what-has-been-changed }

- Output 클래스가 Response 클래스로 변경되었습니다.
- 메서드 이름이 변경되었습니다.

## 업그레이드 가이드 {: #upgrade-guide }

1.  HTTP Response 클래스의 메서드 이름이 약간 다릅니다. 가장 중요한 이름 변경은 밑줄 메서드 이름에서 camelCase로의 전환입니다. 버전 3의 `set_content_type()` 메서드는 이제 `setContentType()`이 되는 식입니다.
2.  대부분의 경우 `$this->output`을 `$this->response`로 변경한 후 메서드를 이어서 써야 합니다. 모든 메서드는 [HTTP 응답](../outgoing/response.md)에서 확인할 수 있습니다.

## 코드 예제 {: #code-example }

### CodeIgniter 버전 3.x {: #codeigniter-version-3x }

<!-- lint-ignore -->
```php
<?php

$this->output->set_status_header(404);

// ...

$this->output
    ->set_content_type('application/json')
    ->set_output(json_encode(array('foo' => 'bar')));
```

### CodeIgniter 버전 4.x {: #codeigniter-version-4x }

```php
<?php

$this->response->setStatusCode(404);

// ...

return $this->response->setJSON(['foo' => 'bar']);
```
