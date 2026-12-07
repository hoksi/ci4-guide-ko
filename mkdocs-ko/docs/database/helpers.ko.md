# 쿼리 헬퍼 메서드 {: #query-helper-methods }

## 쿼리 실행으로부터의 정보 {: #information-from-executing-a-query }

### $db->insertID() {: #db-insertid }

데이터베이스 삽입을 수행할 때의 삽입 ID 번호입니다.

### $db->affectedRows() {: #db-affectedrows }

"쓰기" 유형의 쿼리 (삽입, 업데이트 등)를 수행할 때 영향을 받는 행의 수를 표시합니다.

!!! note "참고"
    MySQL에서 "DELETE FROM TABLE"은 0개의 영향을 받는 행을 반환합니다. 데이터베이스 클래스에는 올바른 수의 영향을 받는 행을 반환할 수 있게 하는 작은 해킹이 있습니다. 기본적으로 이 해킹은 활성화되어 있지만 데이터베이스 드라이버 파일에서 비활성화할 수 있습니다.

### $db->getLastQuery() {: #db-getlastquery }

실행된 마지막 쿼리를 나타내는 Query 객체를 반환합니다 (쿼리 문자열, 결과가 아님).

## 데이터베이스 정보 {: #information-about-your-database }

### $builder->countAll() {: #builder-countall }

특정 테이블의 행 수를 결정하도록 합니다. 먼저 `$db->table()`로 테이블을 선택합니다. 선택적 불리언(boolean) 매개변수는 Query Builder의 상태를 재설정할지 여부를 제어합니다.

```php
<?php

echo $db->table('my_table')->countAll();
// Produces an integer, like 25
```

### $builder->countAllResults() {: #builder-countallresults }

특정 결과 집합의 행 수를 결정하도록 합니다. 먼저 `$db->table()`로 테이블을 선택합니다. 선택적 불리언(boolean) 매개변수는 Query Builder의 상태를 재설정할지 여부를 제어합니다.

```php
<?php

echo $db->table('my_table')->like('title', 'match')->countAllResults();
// Produces an integer, like 5
```

### $db->getPlatform() {: #db-getplatform }

실행 중인 데이터베이스 플랫폼 (DBDriver)을 출력합니다 (MySQLi, SQLSRV, Postgre 등):

```php
<?php

echo $db->getPlatform();
```

### $db->getVersion() {: #db-getversion }

실행 중인 데이터베이스 버전을 출력합니다:

```php
<?php

echo $db->getVersion();
```
