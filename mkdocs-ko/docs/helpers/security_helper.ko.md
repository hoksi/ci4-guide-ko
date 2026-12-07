# 보안(Security) 헬퍼 {: #security-helper }

보안(Security) 헬퍼 파일에는 보안과 관련된 함수가 포함되어 있습니다.

## 헬퍼 로드 {: #loading-this-helper }

이 헬퍼는 다음 코드를 사용하여 로드합니다:

```php
<?php

helper('security');
```

## 사용 가능한 함수 {: #available-functions }

다음 함수들을 사용할 수 있습니다:

#### sanitize_filename($filename[, $relativePath = false]) {: #sanitize_filenamefilename-relativepath-false }

- **매개변수**  
    - **$filename** `string` 파일명
    - **$relativePath** `bool` 상대 경로 허용 여부 (v4.6.2부터 사용 가능)

- **반환값**: 정제된 파일명

- **반환 타입**: `string`

디렉터리 탐색 공격으로부터 보호합니다.

백슬래시는 항상 제거됩니다. `$relativePath`가 `true`이면 `path/to/file.txt`와 같은 상대 경로를 허용하기 위해 슬래시는 그대로 유지되며, 상위 디렉터리 이동 시퀀스(`../`)와 선행 슬래시는 제거됩니다.

!!! note "참고"
    이 헬퍼에 상대 경로를 전달할 때는 Windows를 포함해 디렉터리 구분자로 슬래시(`/`)를 사용하십시오.

자세한 내용은 [보안(Security) 라이브러리](../libraries/security.md) 문서를 참조하십시오.

#### strip_image_tags($str) {: #strip_image_tagsstr }

- **매개변수**  
    - **$str** `string` 입력 문자열

- **반환값**: 이미지 태그가 제거된 입력 문자열

- **반환 타입**: `string`

이 함수는 이미지 태그를 해당 `src` 값으로 치환하고, `src`가 없는 태그는 제거합니다. HTML을 정제하거나 반환 값을 이스케이프하지는 않습니다. 결과를 텍스트로 표시할 때는 적절한 이스케이프를 적용하세요.

!!! note "참고"
    태그 치환에 실패하거나 반복 한도에 도달하면, 남아 있는 `<img` 접두사는 `&lt;img`로 이스케이프되므로 결과에 이스케이프된 태그 텍스트가 포함될 수 있습니다.

예시:

```php
<?php

$string = strip_image_tags($string);
```

#### encode_php_tags($str) {: #encode_php_tagsstr }

- **매개변수**  
    - **$str** `string` 입력 문자열

- **반환값**: 안전하게 형식화된 문자열

- **반환 타입**: `string`

이 함수는 PHP 태그를 엔티티로 변환하는 보안 함수입니다.

예시:

```php
<?php

$string = encode_php_tags($string);
```
