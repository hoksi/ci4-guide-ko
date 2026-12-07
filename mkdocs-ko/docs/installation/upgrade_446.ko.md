# 4.4.5에서 4.4.6으로 업그레이드 {: #upgrading-from-445-to-446 }

설치 방법에 맞는 업그레이드 안내를 참고하세요.

- [Composer Installation App Starter Upgrading](installing_composer.md#upgrading)
- [Composer Installation Adding CodeIgniter4 to an Existing Project Upgrading](installing_composer.md#upgrading_1)
- [Manual Installation Upgrading](installing_manual.md#upgrading)

## 주요 변경사항 {: #breaking-changes }

### Time::createFromTimestamp() 타임존 변경 {: #timecreatefromtimestamp-timezone-change }

타임존을 지정하지 않으면 이제 [Time::createFromTimestamp()](../libraries/time.md#createfromtimestamp)는 앱의 타임존으로 설정된 Time 인스턴스를 반환합니다.

UTC 타임존을 유지하려면 `setTimezone('UTC')`를 호출해야 합니다:

```
use CodeIgniter\I18n\Time;

$time = Time::createFromTimestamp(1501821586)->setTimezone('UTC');
```

## 프로젝트 파일 {: #project-files }

**프로젝트 공간**(root, app, public, writable)의 일부 파일이 업데이트되었습니다. 이 파일들은 **system** 범위 밖에 있으므로 직접 개입하지 않으면 변경되지 않습니다.

프로젝트 공간의 변경 사항 병합을 도와주는 서드파티 CodeIgniter 모듈이 있습니다: [Explore on Packagist](https://packagist.org/explore/?query=codeigniter4%20updates).

### 전체 변경사항 {: #all-changes }

다음은 변경이 있었던 **프로젝트 공간**의 모든 파일 목록입니다; 많은 파일이 런타임에 영향을 미치지 않는 단순한 주석 또는 서식 변경입니다:

- **app/Config/App.php**
- **app/Config/Routing.php**
- **app/Views/welcome_message.php**
- **composer.json**
