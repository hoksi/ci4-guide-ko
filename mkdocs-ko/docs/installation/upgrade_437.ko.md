# 4.3.6에서 4.3.7로 업그레이드 {: #upgrading-from-436-to-437 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### 기능 테스트 요청 본문 {: #feature-testing-request-body }

다음을 호출하는 경우:

1.  [withBody()](../testing/feature.md#setting-the-body)
2.  그리고 [withBodyFormat()](../testing/feature.md#formatting-the-request)
3.  그리고 `$params`를 [call()](../testing/feature.md#requesting-a-page)(또는 단축 메서드)에 전달하면

요청 본문의 우선순위가 변경되었습니다. 이 변경의 영향을 받는 테스트 코드가 있다면 수정하십시오.

예를 들어, 이제 `$params`가 요청 본문을 구성하는 데 사용되며, `$body`는 사용되지 않습니다:

```
$this->withBody($body)->withBodyFormat('json')->call('post', $params)
```

이전에는 `$body`가 요청 본문에 사용되었습니다.

### Validation::loadRuleGroup()의 반환값 {: #return-value-of-validationloadrulegroup }

`Validation::loadRuleGroup()`의 반환값이 "**규칙 배열**"에서 "**규칙 배열**과 **customErrors 배열**의 **배열**" (`[rules, customErrors]`)로 변경되었습니다.

이 메서드를 사용하는 경우 다음과 같이 코드를 업데이트하십시오:

```
$rules = $this->validation->loadRuleGroup($rules);
    ↓
[$rules, $customErrors] = $this->validation->loadRuleGroup($rules);
```

## 프로젝트 파일 {: #project-files }

**프로젝트 공간** (root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Packagist에서 찾아보기](https://packagist.org/explore/?query=codeigniter4%20updates).

### 내용 변경사항 {: #content-changes }

다음 파일들은 중요한 변경(사용 중단 또는 시각적 조정 포함)이 있었으며, 업데이트된 버전을 애플리케이션에 병합하는 것을 권장합니다:

#### 설정 {: #config }

- **app/Config/Kint.php**

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/App.php**
- **app/Config/Autoload.php**
- **app/Config/Cache.php**
- **app/Config/ContentSecurityPolicy.php**
- **app/Config/Filters.php**
- **app/Config/Kint.php**
- **app/Config/Logger.php**
- **app/Config/Migrations.php**
- **app/Config/Modules.php**
- **app/Config/Paths.php**
- **app/Controllers/BaseController.php**
- **app/Controllers/Home.php**
- **composer.json**
