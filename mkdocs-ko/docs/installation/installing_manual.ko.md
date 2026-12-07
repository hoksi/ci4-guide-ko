# 수동 설치 {: #manual-installation }

[CodeIgniter 4 프레임워크](https://github.com/codeigniter4/framework) 저장소에는 프레임워크의 출시 버전이 포함되어 있습니다. Composer를 사용하지 않으려는 개발자를 위한 방법입니다.

**app** 폴더 안에서 앱을 개발하고, **public** 폴더가 외부에 공개되는 문서 루트가 됩니다. **system** 폴더 안의 내용은 절대 변경하지 마세요!

!!! note "참고"
    이 설치 방법은 [CodeIgniter 3](https://codeigniter.com/userguide3/installation/index.html)에 설명된 방법과 가장 유사합니다.

## 설치 {: #installation }

[최신 버전](https://github.com/CodeIgniter4/framework/releases/latest)을 다운로드하고 프로젝트 루트가 될 위치에 압축을 해제하세요.

!!! note "참고"
    v4.4.0 이전의 CodeIgniter 오토로더는 특정 운영체제의 파일 이름에서 허용되지 않는 특수 문자를 허용하지 않았습니다. 사용할 수 있는 기호는 `/`, `_`, `.`, `:`, `\` 및 공백이었습니다. 따라서 `(`, `)` 등과 같은 특수 문자가 포함된 폴더 아래에 CodeIgniter를 설치하면 작동하지 않았습니다. v4.4.0부터 이 제한이 제거되었습니다.

## 초기 설정 {: #initial-configuration }

설치 후 몇 가지 초기 설정이 필요합니다. 자세한 내용은 [초기 설정](running.md#initial-configuration)을 참조하세요.

## 업그레이드 {: #upgrading }

프레임워크의 새 사본을 다운로드하고 **system** 폴더를 교체하세요.

[업그레이드 지침](upgrading.md) 및 [변경 로그](../changelogs/index.md)를 읽고 호환성이 중단되는 변경 사항(Breaking Changes)과 개선 사항을 확인하세요.

## 장점 {: #pros }

다운로드하고 실행.

## 단점 {: #cons }

**프로젝트 공간**(루트, app, public, tests, writable)의 파일 변경 사항을 직접 확인하고 병합해야 합니다.

## 구조 {: #structure }

설정 후 프로젝트의 폴더 구조:

- app, public, tests, writable, system

## 번역 설치 {: #translations-installation }

시스템 메시지 번역을 활용하려면 비슷한 방법으로 프로젝트에 추가할 수 있습니다.

[최신 버전](https://github.com/codeigniter4/translations/releases/latest)을 다운로드하세요. 다운로드한 zip 파일을 압축 해제하고 그 안의 **Language** 폴더 내용을 **app/Language** 폴더에 복사하세요.

번역 업데이트를 반영하려면 이 과정을 반복해야 합니다.
