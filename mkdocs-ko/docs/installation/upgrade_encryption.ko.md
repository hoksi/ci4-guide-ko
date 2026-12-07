# 암호화 업그레이드 {: #upgrade-encryption }

## 문서 {: #documentation }

- [암호화 라이브러리 문서 CodeIgniter 3.x](http://codeigniter.com/userguide3/libraries/encryption.html)
- [암호화 서비스 문서 CodeIgniter 4.x](../libraries/encryption.md)

## 변경된 사항 {: #what-has-been-changed }

- PHP 7.2부터 deprecated된 `MCrypt`에 대한 지원이 중단되었습니다.

## 업그레이드 가이드 {: #upgrade-guide }

1.  설정에서 `$config['encryption_key'] = 'abc123';`이 **application/config/config.php**에서 **app/Config/Encryption.php**의 `public $key = 'abc123';`으로 이동되었습니다.
2.  CI3의 암호화로 암호화된 데이터를 복호화해야 하는 경우, 호환성을 유지하도록 설정을 구성하십시오. [Configuration to Maintain Compatibility with CI3](../libraries/encryption.md#configuration-to-maintain-compatibility-with-ci3)를 참조하십시오.
3.  암호화 라이브러리를 사용한 모든 곳에서 `$this->load->library('encryption');`을 `$encrypter = service('encrypter');`로 교체하고, 다음 코드 예제와 같이 암호화 및 복호화 메서드를 변경해야 합니다.

## 코드 예제 {: #code-example }

### CodeIgniter 버전 3.x {: #codeigniter-version-3x }

```php
<?php

$this->load->library('encryption');

$plain_text = 'This is a plain-text message!';
$ciphertext = $this->encryption->encrypt($plain_text);

// Outputs: This is a plain-text message!
echo $this->encryption->decrypt($ciphertext);
```

### CodeIgniter 버전 4.x {: #codeigniter-version-4x }

```php
<?php

$encrypter = service('encrypter');

$plainText  = 'This is a plain-text message!';
$ciphertext = $encrypter->encrypt($plainText);

// Outputs: This is a plain-text message!
echo $encrypter->decrypt($ciphertext);
```
