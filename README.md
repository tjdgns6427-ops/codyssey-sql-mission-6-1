# 스터디 신청·출석 관리

**Codyssey AI 미션 6-1 · SQLite**

스터디를 운영할 때 필요한 세션 일정, 신청 명단, 남은 좌석, 출석 기록을 관리하는 데이터베이스입니다. 회원과 세션을 신청 테이블로 연결하고, 운영자가 자주 확인하는 정보를 SQL로 조회합니다.

**테이블 4개 · 1:N 관계 3개 · 샘플 데이터 74행 · 핵심 쿼리 15개**

[실행 방법](#실행-방법) · [데이터 모델](#데이터-모델) · [쿼리 목록](#쿼리-목록) · [실행 결과](results/query-results.md)

## 실행 방법

SQLite CLI **3.37.0 이상**에서 실행합니다. 버전은 `sqlite3 --version`으로 확인할 수 있습니다. [SQLite CLI 안내](https://sqlite.org/cli.html) · [STRICT 테이블](https://sqlite.org/stricttables.html)

저장소 루트에서 아래 명령을 실행해 연습용 DB를 엽니다.

```sh
sqlite3 :memory:
```

`sqlite>` 프롬프트에서 아래 명령을 순서대로 실행합니다.

```text
.bail on
.headers on
.mode column
.read sql/01_schema.sql
.read sql/02_seed.sql
.read sql/03_queries.sql
PRAGMA index_info('idx_study_sessions_topic_starts_at');
```

Q13·Q14는 샘플 데이터를 바꾸므로, 처음 결과를 다시 보려면 `.quit`으로 종료한 뒤 새 `:memory:` 연결에서 위 순서를 반복합니다. DB를 파일로 보관하려면 `:memory:` 대신 새 파일명(예: `study.db`)을 사용합니다.

| 제출 파일 | 내용 |
| --- | --- |
| [01_schema.sql](sql/01_schema.sql) | 테이블과 PK·FK·제약조건 생성 |
| [02_seed.sql](sql/02_seed.sql) | 가상 회원, 주제, 세션, 신청 기록 입력 |
| [03_queries.sql](sql/03_queries.sql) | Q01~Q15와 쿼리별 설명 |
| [query-results.md](results/query-results.md) | 전체 쿼리의 실제 실행 결과 |

## 데이터 모델

```mermaid
erDiagram
    topics ||..o{ study_sessions : "분류"
    study_sessions ||--o{ registrations : "신청 접수"
    members ||--o{ registrations : "신청"

    topics {
        integer topic_id PK
        text topic_name UK
    }
    study_sessions {
        integer session_id PK
        integer topic_id FK
        text title
        text starts_at
        integer duration_minutes
        integer capacity
    }
    members {
        integer member_id PK
        text display_name
        text email UK
        text joined_on
    }
    registrations {
        integer session_id PK, FK
        integer member_id PK, FK
        text applied_on
        text status
    }
```

| 테이블 | 행 수 | 저장하는 내용 |
| --- | ---: | --- |
| `members` | 12 | 회원의 이름, 이메일, 가입일 |
| `topics` | 10 | SQL, Python 등 세션의 주제 |
| `study_sessions` | 14 | 주제에 속한 개별 세션의 일정, 예정 시간, 정원 |
| `registrations` | 38 | 회원 한 명이 세션 한 개에 신청한 날짜와 상태 |

- **회원과 세션의 연결.** 회원은 여러 세션에 신청할 수 있고, 세션 하나에 여러 회원이 신청할 수 있습니다. 이 N:M 관계를 `registrations`의 두 외래 키로 연결합니다. 복합 PK `(session_id, member_id)`는 한 회원이 같은 세션에 두 번 신청하는 것을 막습니다.
- **데이터 무결성.** 필수 정보에는 `NOT NULL`, 이메일과 주제명에는 `UNIQUE`를 적용했습니다. 신청 상태는 `registered`(신청), `attended`(출석), `cancelled`(취소)로 제한합니다. 각 스크립트의 `PRAGMA foreign_keys = ON`은 해당 SQLite 연결에서 존재하지 않는 회원·세션·주제 참조를 막습니다.
- **조회 기준.** 날짜와 시각은 각각 `YYYY-MM-DD`, `YYYY-MM-DD HH:MM` 형식의 텍스트로 저장합니다. Q09는 실행하는 날에 따라 값이 바뀌지 않도록 2026년 11월 28일 00:00을 기준으로 예정 세션을 조회합니다.

## 쿼리 목록

번호를 누르면 해당 쿼리의 실제 결과로 이동합니다.

| 번호 | 유형 | 확인하는 내용 |
| --- | --- | --- |
| [Q01](results/query-results.md#q01) | 기본 조회 | 최근 가입 회원 5명 |
| [Q02](results/query-results.md#q02) | 기본 조회 | 90분 이상인 세션을 긴 순서대로 |
| [Q03](results/query-results.md#q03) | 기본 조회 | 제목에 `SQL`이 포함된 세션 |
| [Q04](results/query-results.md#q04) | 기본 조회 | 11월 SQL 주제 세션을 시간순으로 |
| [Q05](results/query-results.md#q05) | `INNER JOIN` | 세션별 주제 이름 |
| [Q06](results/query-results.md#q06) | `INNER JOIN` | SQL JOIN 실습의 유효 신청 명단 |
| [Q07](results/query-results.md#q07) | `INNER JOIN` | 김나래 회원의 세션·주제별 신청 이력 |
| [Q08](results/query-results.md#q08) | `LEFT JOIN` | 신청 기록 자체가 없는 회원 |
| [Q09](results/query-results.md#q09) | `COUNT` + `GROUP BY` | 예정 세션의 유효 신청 수와 잔여 좌석 |
| [Q10](results/query-results.md#q10) | `SUM` + `GROUP BY` | 회원별 출석 세션의 예정 시간 합계 |
| [Q11](results/query-results.md#q11) | `AVG` + `GROUP BY` | 주제별 세션 수와 평균 소요 시간 |
| [Q12](results/query-results.md#q12) | 서브쿼리 | 전체 평균보다 오래 걸리는 세션 |
| [Q13](results/query-results.md#q13) | `UPDATE` | 박지후 회원의 출석 반영 |
| [Q14](results/query-results.md#q14) | `DELETE` | 잘못 입력된 취소 기록 한 건 삭제 |
| [Q15](results/query-results.md#q15) | `CREATE INDEX` | 주제와 시작 시각으로 검색하는 Q04 지원 |

### 실행 결과에서 볼 부분

- **잔여 좌석 (Q09).** ‘SQL 집계와 HAVING’은 정원 4명에 유효 신청 4건으로 잔여 0석입니다. 취소 이력만 있는 세션과 신청 이력이 없는 세션도 각각 0건으로 표시됩니다. `LEFT JOIN`의 `ON`에서 신청 상태를 고르고, 매칭된 회원 ID만 `COUNT`합니다.
- **수정과 삭제 (Q13·Q14).** `RETURNING`으로 바뀐 행을 확인합니다. 수정은 출석이 반영된 새 상태, 삭제는 지운 행의 기존 상태를 반환합니다. [SQLite RETURNING](https://sqlite.org/lang_returning.html)
- **인덱스 (Q15).** `(topic_id, starts_at)` 순으로 구성했습니다. Q04 실행 계획에서 생성 전의 테이블 스캔과 생성 후의 인덱스 검색을 확인할 수 있습니다. [Q15 실행 결과](results/query-results.md#q15)
