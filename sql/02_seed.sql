-- 가상 샘플 데이터. 외래 키가 참조하는 부모 테이블부터 입력한다.
-- SQLite 전용: 외래 키 검사는 연결별로 활성화한다.
PRAGMA foreign_keys = ON;

BEGIN;

INSERT INTO members (member_id, display_name, email, joined_on) VALUES
    ( 1, '김나래', 'narae@example.com', '2026-10-12'),
    ( 2, '이도윤', 'doyun@example.com', '2026-10-14'),
    ( 3, '박지후', 'jihu@example.com', '2026-10-17'),
    ( 4, '최서윤', 'seoyun@example.com', '2026-10-20'),
    ( 5, '정민재', 'minjae@example.com', '2026-10-21'),
    ( 6, '오하린', 'harin@example.com', '2026-10-24'),
    ( 7, '한유진', 'yujin@example.com', '2026-10-27'),
    ( 8, '윤서준', 'seojun@example.com', '2026-11-02'),
    ( 9, '임가온', 'gaon@example.com', '2026-11-07'),
    (10, '조시우', 'siwoo@example.com', '2026-11-15'),
    (11, '배소율', 'soyul@example.com', '2026-11-20'),
    (12, '신지안', 'jian@example.com', '2026-11-25');

INSERT INTO topics (topic_id, topic_name) VALUES
    ( 1, 'SQL'),
    ( 2, 'Python'),
    ( 3, 'Git'),
    ( 4, 'Docker'),
    ( 5, '데이터 모델링'),
    ( 6, '자료구조'),
    ( 7, '알고리즘'),
    ( 8, '리눅스'),
    ( 9, '데이터 시각화'),
    (10, '웹 기초');

INSERT INTO study_sessions (session_id, topic_id, title, starts_at, duration_minutes, capacity) VALUES
    ( 1,  3, 'Git 브랜치 기초',         '2026-11-02 19:00',  60, 6),
    ( 2,  2, 'Python 함수와 테스트',    '2026-11-04 19:00',  90, 8),
    ( 3,  8, '리눅스 파일과 권한',      '2026-11-06 19:30',  60, 6),
    ( 4,  1, 'SQL JOIN 실습',          '2026-11-09 19:00',  90, 8),
    ( 5,  5, 'ERD에서 테이블로',        '2026-11-11 19:30',  75, 6),
    ( 6,  4, 'Docker 이미지와 볼륨',   '2026-11-13 19:00',  90, 8),
    ( 7,  6, '스택과 큐',               '2026-11-16 19:00',  60, 6),
    ( 8,  7, '그래프 탐색',             '2026-11-18 19:00', 120, 8),
    ( 9,  9, '데이터 시각화 기초',      '2026-11-20 19:00',  75, 6),
    (10, 10, 'HTTP 요청과 응답',        '2026-11-23 19:00',  60, 6),
    (11,  1, 'SQL 집계와 HAVING',      '2026-11-28 14:00',  90, 4),
    (12,  1, 'SQL 서브쿼리 실습',      '2026-11-29 14:00',  75, 4),
    (13,  2, 'Python 파일 입출력',     '2026-11-30 19:00',  60, 6),
    (14,  1, 'SQL 인덱스와 실행 계획', '2026-12-02 19:00', 105, 6);

INSERT INTO registrations (session_id, member_id, applied_on, status) VALUES
    ( 1,  1, '2026-10-28', 'attended'),
    ( 1,  2, '2026-10-29', 'attended'),
    ( 1,  3, '2026-10-30', 'cancelled'),
    ( 2,  1, '2026-10-29', 'attended'),
    ( 2,  4, '2026-10-30', 'attended'),
    ( 2,  5, '2026-11-01', 'cancelled'),
    ( 3,  2, '2026-11-02', 'attended'),
    ( 3,  6, '2026-11-03', 'attended'),
    ( 4,  1, '2026-11-04', 'attended'),
    ( 4,  2, '2026-11-04', 'attended'),
    ( 4,  3, '2026-11-05', 'registered'),
    ( 4,  4, '2026-11-05', 'cancelled'),
    ( 4,  5, '2026-11-06', 'attended'),
    ( 5,  3, '2026-11-06', 'attended'),
    ( 5,  5, '2026-11-07', 'attended'),
    ( 5,  7, '2026-11-08', 'attended'),
    ( 6,  4, '2026-11-08', 'attended'),
    ( 6,  6, '2026-11-08', 'attended'),
    ( 6,  7, '2026-11-10', 'attended'),
    ( 7,  3, '2026-11-11', 'attended'),
    ( 7,  8, '2026-11-12', 'attended'),
    ( 8,  1, '2026-11-12', 'attended'),
    ( 8,  5, '2026-11-13', 'attended'),
    ( 8,  8, '2026-11-14', 'attended'),
    ( 8,  9, '2026-11-15', 'cancelled'),
    ( 9,  6, '2026-11-14', 'attended'),
    ( 9,  9, '2026-11-16', 'attended'),
    (10,  7, '2026-11-18', 'attended'),
    (10,  8, '2026-11-18', 'attended'),
    (10,  9, '2026-11-19', 'attended'),
    (11,  1, '2026-11-21', 'registered'),
    (11,  3, '2026-11-21', 'registered'),
    (11,  5, '2026-11-22', 'cancelled'),
    (11,  6, '2026-11-23', 'registered'),
    (11,  8, '2026-11-24', 'registered'),
    (12,  2, '2026-11-23', 'registered'),
    (12,  4, '2026-11-25', 'registered'),
    (13, 10, '2026-11-25', 'cancelled');

COMMIT;
