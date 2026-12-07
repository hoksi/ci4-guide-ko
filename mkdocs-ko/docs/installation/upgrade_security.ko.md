# 보안 업그레이드 {: #upgrade-security }

## 문서 {: #documentation }

- [보안 클래스 문서 CodeIgniter 3.x](http://codeigniter.com/userguide3/libraries/security.html)
- [보안 문서 CodeIgniter 4.x](../libraries/security.md)

!!! note "참고"
    [폼 헬퍼](../helpers/form_helper.md)를 사용하고 CSRF 필터를 전역적으로 활성화하면, `form_open()`이 폼에 숨겨진 CSRF 필드를 자동으로 삽입합니다. 따라서 직접 업그레이드할 필요가 없습니다.

## 변경된 사항 {: #what-has-been-changed }

- HTML 폼에 CSRF 토큰을 구현하는 방법이 변경되었습니다.

## 업그레이드 가이드 {: #upgrade-guide }

1.  CI4에서 CSRF 보호를 활성화하려면 **app/Config/Filters.php**에서 활성화해야 합니다:

    ```php
    <?php

    namespace Config;

    use CodeIgniter\Config\BaseConfig;

    class Filters extends BaseConfig
    {
        // ...

        /**
         * @var array{
         *     before?: array<string, array{except: list<string>|string}>|list<string>,
         *     after?: array<string, array{except: list<string>|string}>|list<string>
         * }
         */
        public array $globals = [
            'before' => [
                // 'honeypot',
                'csrf',
            ],
        ];

        // ...
    }
    ```

2.  HTML 폼에서 `<input type="hidden" name="<?= $csrf['name'] ?>" value="<?= $csrf['hash'] ?>" />`와 유사한 CSRF 입력 필드를 제거해야 합니다.

3.  이제 `form_open()`을 사용하지 않는 경우, HTML 폼의 본문 어딘가에 `<?= csrf_field() ?>`를 추가해야 합니다.

## 코드 예제 {: #code-example }

### CodeIgniter 버전 3.x {: #codeigniter-version-3x }

<!-- lint-ignore -->
```php
<?php

$csrf = array(
    'name' => $this->security->get_csrf_token_name(),
    'hash' => $this->security->get_csrf_hash()
);

?>

<form>
    <input name="name" type="text">
    <input name="email" type="text">
    <input name="password" type="password">

    <input type="hidden" name="<?= $csrf['name'] ?>" value="<?= $csrf['hash'] ?>">
    <input type="submit" value="Save">
</form>
```

### CodeIgniter 버전 4.x {: #codeigniter-version-4x }

```php
<form>
    <input name="name" type="text">
    <input name="email" type="text">
    <input name="password" type="password">

    <?= csrf_field() ?>
    <input type="submit" value="Save">
</form>
```
