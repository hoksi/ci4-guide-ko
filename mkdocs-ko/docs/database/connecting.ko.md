# 데이터베이스 연결 {: #connecting-to-your-database }

## 데이터베이스에 연결 {: #connecting-to-a-database }

### 기본 그룹에 연결 {: #connecting-to-the-default-group }

필요한 함수나 클래스 생성자에 이 코드 줄을 추가하여 데이터베이스에 연결할 수 있습니다. 이렇게 하면 데이터베이스를 해당 클래스에서 전역적으로 사용할 수 있습니다.

```php
$db = \Config\Database::connect();
```

위의 함수가 첫 번째 매개변수에 정보를 **포함하지 않으면**, 데이터베이스 구성 파일에 지정된 기본 그룹에 연결됩니다. 대부분의 사람들에게 이것이 선호하는 사용 방법입니다.

위의 줄을 단순히 래핑한 편의 메서드가 있으며 편의상 제공됩니다:

```php
$db = db_connect();
```

### 사용 가능한 매개변수 {: #available-parameters }

**\Config\Database::connect($group = null, bool $getShared = true): BaseConnection**

1.  `$group`: 데이터베이스 그룹 이름으로, 구성 클래스의 속성 이름과 일치해야 하는 문자열입니다. 기본값은 `Config\Database::$defaultGroup`입니다.
2.  `$getShared`: true/false (boolean). 공유 연결을 반환할지 여부입니다 (아래의 여러 데이터베이스에 연결 참조).

### 특정 그룹에 연결 {: #connecting-to-specific-group }

이 함수의 첫 번째 매개변수는 구성 파일에서 특정 데이터베이스 그룹을 지정하는 데 **선택적으로** 사용할 수 있습니다.

구성 파일에서 특정 그룹을 선택하려면 다음과 같이 할 수 있습니다:

```php
$db = \Config\Database::connect('group_name');
```

여기서 `group_name`은 구성 파일의 연결 그룹 이름입니다.

### 같은 데이터베이스에 대한 여러 연결 {: #multiple-connections-to-same-database }

기본적으로 `connect()` 메서드는 매번 동일한 데이터베이스 연결 인스턴스를 반환합니다. 같은 데이터베이스에 대한 별도의 연결이 필요한 경우 두 번째 매개변수로 `false`를 보내십시오:

```php
$db = \Config\Database::connect('group_name', false);
```

## 여러 데이터베이스에 연결 {: #connecting-to-multiple-databases }

동시에 두 개 이상의 데이터베이스에 연결해야 하는 경우 다음과 같이 할 수 있습니다:

```php
$db1 = \Config\Database::connect('group_one');
$db2 = \Config\Database::connect('group_two');
```

참고: `group_one` 및 `group_two`라는 단어를 연결 중인 특정 그룹 이름으로 변경하십시오.

!!! note "참고"
    같은 연결에서 다른 데이터베이스만 사용하면 되는 경우 별도의 데이터베이스 구성을 만들 필요가 없습니다. 필요할 때 다음과 같이 다른 데이터베이스로 전환할 수 있습니다: `$db->setDatabase($database2_name);`

## 사용자 정의 설정으로 연결 {: #connecting-with-custom-settings }

그룹 이름 대신 데이터베이스 설정 배열을 전달하여 사용자 정의 설정을 사용하는 연결을 얻을 수 있습니다. 전달된 배열은 구성 파일에서 그룹이 정의된 것과 동일한 형식이어야 합니다:

```php
$custom = [
    'DSN'      => '',
    'hostname' => 'localhost',
    'username' => '',
    'password' => '',
    'database' => '',
    'DBDriver' => 'MySQLi',
    'DBPrefix' => '',
    'pConnect' => false,
    'DBDebug'  => true,
    'charset'  => 'utf8mb4',
    'DBCollat' => 'utf8mb4_general_ci',
    'swapPre'  => '',
    'encrypt'  => false,
    'compress' => false,
    'strictOn' => false,
    'failover' => [],
    'port'     => 3306,
];
$db = \Config\Database::connect($custom);
```

## 다시 연결 / 연결 유지 {: #reconnecting-keeping-the-connection-alive }

무거운 PHP 작업(예: 이미지 처리)을 수행하는 동안 데이터베이스 서버의 유휴 시간 초과가 초과되면, 추가 쿼리를 보내기 전에 `reconnect()` 메서드 호출을 고려해야 합니다. 이를 통해 연결을 정상적으로 유지하거나 다시 설정할 수 있습니다.

`reconnect()` 메서드는 서버에 핑을 보내 연결이 여전히 살아 있는지 확인합니다. 연결이 끊어진 경우에는 연결을 닫고 다시 맺습니다. 열려 있던 트랜잭션은 이전 연결과 함께 종료됩니다. `reconnect()`는 새 연결을 열기 전에 트랜잭션 깊이를 초기화하고 트랜잭션을 실패로 표시하므로, `transComplete()`는 성공을 보고하지 않습니다. OCI8에서는 커밋 모드가 자동 커밋으로 돌아갑니다.

위에서 설명한 트랜잭션 상태 초기화는 `ping()`이 false를 반환할 때만 발생합니다. PostgreSQL에서는 `ping()`이 `pg_ping()`을 사용하는데, 이는 끊어진 연결을 다시 맺고 true를 반환할 수 있습니다. 이 경우 `reconnect()`는 트랜잭션 상태를 초기화하지 않습니다.

끊어진 트랜잭션은 새 연결에서 재개되지 않습니다. 이후의 쓰기 작업은 자동으로 커밋될 수 있으며 `transComplete()`를 호출해도 롤백할 수 없습니다. 작업이 원자적으로 유지되어야 한다면 남은 쿼리의 실행을 중단하십시오. 전체 작업을 재시도할지 여부를 결정하기 전에, 중첩된 트랜잭션 그룹을 포함해 전체 트랜잭션을 소유한 애플리케이션 레벨에서 장애를 처리하십시오.

```php
$db->reconnect();
```

## 수동으로 연결 종료 {: #manually-closing-the-connection }

CodeIgniter가 데이터베이스 연결 종료를 지능적으로 처리하지만, 연결을 명시적으로 종료할 수 있습니다.

```php
$db->close();
```
