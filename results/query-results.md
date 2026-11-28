# SQL 실행 결과

SQLite 3.50.4에서 새 인메모리 DB를 열고, 스키마와 샘플 데이터를 적용한 뒤 Q01부터 Q15까지 순서대로 실행했습니다.

실행 전 샘플 데이터의 행 수입니다.

| 테이블 | 행 수 |
| --- | ---: |
| members | 12 |
| topics | 10 |
| study_sessions | 14 |
| registrations | 38 |

## Q01

**기본 조회** · 가장 최근에 가입한 회원 5명을 조회한다.

| member_id | display_name | joined_on |
| ---: | --- | --- |
| 12 | 신지안 | 2026-11-25 |
| 11 | 배소율 | 2026-11-20 |
| 10 | 조시우 | 2026-11-15 |
| 9 | 임가온 | 2026-11-07 |
| 8 | 윤서준 | 2026-11-02 |

## Q02

**기본 조회** · 90분 이상인 세션을 소요 시간 내림차순으로 조회한다.

| session_id | title | duration_minutes |
| ---: | --- | ---: |
| 8 | 그래프 탐색 | 120 |
| 14 | SQL 인덱스와 실행 계획 | 105 |
| 2 | Python 함수와 테스트 | 90 |
| 4 | SQL JOIN 실습 | 90 |
| 6 | Docker 이미지와 볼륨 | 90 |
| 11 | SQL 집계와 HAVING | 90 |

## Q03

**기본 조회** · 제목에 'SQL'이 들어간 세션을 찾는다.

| session_id | title | starts_at |
| ---: | --- | --- |
| 4 | SQL JOIN 실습 | 2026-11-09 19:00 |
| 11 | SQL 집계와 HAVING | 2026-11-28 14:00 |
| 12 | SQL 서브쿼리 실습 | 2026-11-29 14:00 |
| 14 | SQL 인덱스와 실행 계획 | 2026-12-02 19:00 |

## Q04

**기본 조회** · 11월에 열리는 SQL 주제 세션을 시간순으로 조회한다.

| session_id | title | starts_at |
| ---: | --- | --- |
| 4 | SQL JOIN 실습 | 2026-11-09 19:00 |
| 11 | SQL 집계와 HAVING | 2026-11-28 14:00 |
| 12 | SQL 서브쿼리 실습 | 2026-11-29 14:00 |

## Q05

**INNER JOIN** · 세션 목록에 각 주제 이름을 붙인다.

| session_id | topic_name | title | starts_at |
| ---: | --- | --- | --- |
| 1 | Git | Git 브랜치 기초 | 2026-11-02 19:00 |
| 2 | Python | Python 함수와 테스트 | 2026-11-04 19:00 |
| 3 | 리눅스 | 리눅스 파일과 권한 | 2026-11-06 19:30 |
| 4 | SQL | SQL JOIN 실습 | 2026-11-09 19:00 |
| 5 | 데이터 모델링 | ERD에서 테이블로 | 2026-11-11 19:30 |
| 6 | Docker | Docker 이미지와 볼륨 | 2026-11-13 19:00 |
| 7 | 자료구조 | 스택과 큐 | 2026-11-16 19:00 |
| 8 | 알고리즘 | 그래프 탐색 | 2026-11-18 19:00 |
| 9 | 데이터 시각화 | 데이터 시각화 기초 | 2026-11-20 19:00 |
| 10 | 웹 기초 | HTTP 요청과 응답 | 2026-11-23 19:00 |
| 11 | SQL | SQL 집계와 HAVING | 2026-11-28 14:00 |
| 12 | SQL | SQL 서브쿼리 실습 | 2026-11-29 14:00 |
| 13 | Python | Python 파일 입출력 | 2026-11-30 19:00 |
| 14 | SQL | SQL 인덱스와 실행 계획 | 2026-12-02 19:00 |

## Q06

**INNER JOIN** · SQL JOIN 실습 세션의 유효 신청 명단을 조회한다.

| member_id | display_name | applied_on | status |
| ---: | --- | --- | --- |
| 1 | 김나래 | 2026-11-04 | attended |
| 2 | 이도윤 | 2026-11-04 | attended |
| 3 | 박지후 | 2026-11-05 | registered |
| 5 | 정민재 | 2026-11-06 | attended |

## Q07

**INNER JOIN** · 김나래 회원의 신청 이력을 세션·주제와 함께 확인한다.

| starts_at | topic_name | title | status |
| --- | --- | --- | --- |
| 2026-11-02 19:00 | Git | Git 브랜치 기초 | attended |
| 2026-11-04 19:00 | Python | Python 함수와 테스트 | attended |
| 2026-11-09 19:00 | SQL | SQL JOIN 실습 | attended |
| 2026-11-18 19:00 | 알고리즘 | 그래프 탐색 | attended |
| 2026-11-28 14:00 | SQL | SQL 집계와 HAVING | registered |

## Q08

**LEFT JOIN** · 신청 이력이 한 건도 없는 회원을 찾는다.

| member_id | display_name | joined_on |
| ---: | --- | --- |
| 11 | 배소율 | 2026-11-20 |
| 12 | 신지안 | 2026-11-25 |

## Q09

**집계** · 예정 세션의 유효 신청 수와 남은 좌석 수를 계산한다.

| session_id | title | capacity | registered_count | seats_left |
| ---: | --- | ---: | ---: | ---: |
| 11 | SQL 집계와 HAVING | 4 | 4 | 0 |
| 12 | SQL 서브쿼리 실습 | 4 | 2 | 2 |
| 13 | Python 파일 입출력 | 6 | 0 | 6 |
| 14 | SQL 인덱스와 실행 계획 | 6 | 0 | 6 |

## Q10

**집계** · 회원별로 출석한 세션의 예정 시간을 합산한다.

| member_id | display_name | total_minutes |
| ---: | --- | ---: |
| 1 | 김나래 | 360 |
| 5 | 정민재 | 285 |
| 8 | 윤서준 | 240 |
| 6 | 오하린 | 225 |
| 7 | 한유진 | 225 |
| 2 | 이도윤 | 210 |
| 4 | 최서윤 | 180 |
| 3 | 박지후 | 135 |
| 9 | 임가온 | 135 |

## Q11

**집계** · 주제별 세션 수와 평균 소요 시간을 계산한다.

| topic_name | session_count | avg_minutes |
| --- | ---: | ---: |
| 알고리즘 | 1 | 120.0 |
| SQL | 4 | 90.0 |
| Docker | 1 | 90.0 |
| Python | 2 | 75.0 |
| 데이터 모델링 | 1 | 75.0 |
| 데이터 시각화 | 1 | 75.0 |
| Git | 1 | 60.0 |
| 자료구조 | 1 | 60.0 |
| 리눅스 | 1 | 60.0 |
| 웹 기초 | 1 | 60.0 |

## Q12

**서브쿼리** · 전체 평균보다 오래 걸리는 세션을 찾는다.

| session_id | title | duration_minutes |
| ---: | --- | ---: |
| 8 | 그래프 탐색 | 120 |
| 14 | SQL 인덱스와 실행 계획 | 105 |
| 2 | Python 함수와 테스트 | 90 |
| 4 | SQL JOIN 실습 | 90 |
| 6 | Docker 이미지와 볼륨 | 90 |
| 11 | SQL 집계와 HAVING | 90 |

## Q13

**수정** · SQL JOIN 실습에서 박지후 회원의 출석을 반영한다.

| session_id | member_id | status |
| ---: | ---: | --- |
| 4 | 3 | attended |

변경 전 `registered` → 변경 후 `attended`. 수정된 행은 1개입니다.

## Q14

**삭제** · Python 파일 입출력 세션에 잘못 등록된 취소 기록 한 건을 삭제한다.

| session_id | member_id | status |
| ---: | ---: | --- |
| 13 | 10 | cancelled |

삭제된 행은 1개입니다. 동일한 PK를 다시 조회한 결과 0행입니다.

## Q15

**인덱스** · 같은 주제 안에서 시작 시각 범위를 검색하는 Q04를 지원한다.

`CREATE INDEX` 실행 후 `PRAGMA index_info('idx_study_sessions_topic_starts_at')`로 인덱스 열과 순서를 확인했습니다.

| 순서 | 열 |
| ---: | --- |
| 1 | topic_id |
| 2 | starts_at |

인덱스 생성 전후에 같은 Q04의 `EXPLAIN QUERY PLAN`을 실행한 결과입니다.

| 시점 | 실행 계획 |
| --- | --- |
| 생성 전 | `SCAN study_sessions` |
| 생성 전 | `USE TEMP B-TREE FOR ORDER BY` |
| 생성 후 | `SEARCH study_sessions USING INDEX idx_study_sessions_topic_starts_at (topic_id=? AND starts_at>? AND starts_at<?)` |

생성 후에는 주제와 시작 시각 범위를 인덱스로 검색합니다.
