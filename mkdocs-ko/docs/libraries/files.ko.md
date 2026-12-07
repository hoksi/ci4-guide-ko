# 파일 다루기 {: #working-with-files }

CodeIgniter는 [SplFileInfo](https://www.php.net/manual/en/class.splfileinfo.php) 클래스를 래핑하고 몇 가지 편의 메서드를 추가로 제공하는 File 클래스를 제공합니다. 이 클래스는 [업로드된 파일](uploaded_files.md)과 [이미지](images.md)의 기반 클래스입니다.

## File 인스턴스 가져오기 {: #getting-a-file-instance }

생성자에 파일 경로를 전달하여 새 File 인스턴스를 생성합니다.

```php
$file = new \CodeIgniter\Files\File($path);
```

기본적으로 파일이 반드시 존재할 필요는 없습니다. 그러나 추가 인수로 `true`를 전달하면 파일 존재 여부를 확인하고, 존재하지 않을 경우 `FileNotFoundException()`을 발생시킵니다.

## Spl 활용하기 {: #taking-advantage-of-spl }

인스턴스를 얻으면 다음을 포함한 SplFileInfo 클래스의 모든 기능을 사용할 수 있습니다:

```php
// Get the file's basename
echo $file->getBasename();
// Get last modified time
echo $file->getMTime();
// Get the true real path
echo $file->getRealPath();
// Get the file permissions
echo $file->getPerms();

// Write CSV rows to it.
if ($file->isWritable()) {
    $csv = $file->openFile('w');

    foreach ($rows as $row) {
        $csv->fputcsv($row);
    }
}
```

## 새로운 기능 {: #new-features }

SplFileInfo 클래스의 모든 메서드 외에도 몇 가지 새로운 도구를 사용할 수 있습니다.

### getRandomName() {: #getrandomname }

`getRandomName()` 메서드를 사용하면 현재 타임스탬프가 앞에 붙은 암호학적으로 안전한 무작위 파일명을 생성할 수 있습니다. 이는 파일을 이동할 때 파일명을 추측할 수 없도록 이름을 바꾸는 데 특히 유용합니다:

```php
// Generates something like: 1465965676_385e33f741.jpg
$newName = $file->getRandomName();
```

### getSize() {: #getsize }

파일 크기를 바이트 단위로 반환합니다:

```php
$size = $file->getSize(); // 256901
```

파일이 존재하지 않거나 오류가 발생하면 `RuntimeException`이 발생합니다.

### getSizeByUnit() {: #getsizebyunit }

!!! danger "4.6.0 버전부터 지원 중단(Deprecated)"

파일 크기를 기본적으로 바이트 단위로 반환합니다. 첫 번째 매개변수로 `'kb'` 또는 `'mb'`를 전달하면 각각 키비바이트 또는 메비바이트로 결과를 얻을 수 있습니다:

```php
$bytes     = $file->getSizeByUnit(); // 256901
$kilobytes = $file->getSizeByUnit('kb'); // 250.880
$megabytes = $file->getSizeByUnit('mb'); // 0.245
```

파일이 존재하지 않거나 오류가 발생하면 `RuntimeException`이 발생합니다.

### getSizeByBinaryUnit() {: #getsizebybinaryunit }

!!! success "4.6.0 버전부터 사용 가능"

파일 크기를 기본적으로 바이트 단위로 반환합니다. 첫 번째 매개변수로 다양한 FileSizeUnit 값을 전달하면 각각 키비바이트, 메비바이트 등으로 결과를 얻을 수 있습니다. 두 번째 매개변수로 정밀도 값을 전달하여 소수점 자릿수를 정의할 수 있습니다.

```php
$bytes     = $file->getSizeByBinaryUnit(); // 256901
$kibibytes = $file->getSizeByBinaryUnit(FileSizeUnit::KB); // 250.880
$mebibytes = $file->getSizeByBinaryUnit(FileSizeUnit::MB); // 0.245
```

파일이 존재하지 않거나 오류가 발생하면 `RuntimeException`이 발생합니다.

### getSizeByMetricUnit() {: #getsizebymetricunit }

!!! success "4.6.0 버전부터 사용 가능"

파일 크기를 기본적으로 바이트 단위로 반환합니다. 첫 번째 매개변수로 다양한 FileSizeUnit 값을 전달하면 각각 킬로바이트, 메가바이트 등으로 결과를 얻을 수 있습니다. 두 번째 매개변수로 정밀도 값을 전달하여 소수점 자릿수를 정의할 수 있습니다.

```php
$bytes     = $file->getSizeByMetricUnit(); // 256901
$kilobytes = $file->getSizeByMetricUnit(FileSizeUnit::KB); // 256.901
$megabytes = $file->getSizeByMetricUnit(FileSizeUnit::MB); // 0.256
```

파일이 존재하지 않거나 오류가 발생하면 `RuntimeException`이 발생합니다.

### getMimeType() {: #getmimetype }

파일의 미디어 타입(MIME 타입)을 가져옵니다. 파일 타입을 결정할 때 가능한 한 안전한 것으로 간주되는 방법을 사용합니다:

```php
$type = $file->getMimeType();

echo $type; // image/png
```

### guessExtension() {: #guessextension }

신뢰할 수 있는 `getMimeType()` 메서드를 기반으로 파일 확장자를 결정하려 시도합니다. MIME 타입을 알 수 없는 경우 null을 반환합니다. 이는 단순히 파일명이 제공하는 확장자를 사용하는 것보다 더 신뢰할 수 있는 방법입니다. 확장자를 결정하기 위해 **app/Config/Mimes.php**의 값을 사용합니다:

```php
// Returns 'jpg' (WITHOUT the period)
$ext = $file->guessExtension();
```

### 파일 이동 {: #moving-files }

각 파일은 `move()` 메서드를 사용하여 새 위치로 이동할 수 있습니다. 첫 번째 매개변수로 파일을 이동할 디렉터리를 전달합니다:

```php
$file->move(WRITEPATH . 'uploads');
```

기본적으로 원래 파일명이 사용됩니다. 두 번째 매개변수로 전달하여 새 파일명을 지정할 수 있습니다:

```php
$newName = $file->getRandomName();
$file->move(WRITEPATH . 'uploads', $newName);
```

`move()` 메서드는 이동된 파일에 대한 새 File 인스턴스를 반환하므로, 결과 위치가 필요한 경우 반환값을 반드시 저장해야 합니다:

```php
$file = $file->move(WRITEPATH . 'uploads');
```
