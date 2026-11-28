-- SQLite 전용: 현재 연결의 외래 키 검사를 활성화한다.
PRAGMA foreign_keys = ON;

-- Q01 | 기본 조회 | 가장 최근에 가입한 회원 5명을 조회한다.
-- LIMIT은 SQLite에서 지원하는 행 수 제한 문법이다.
SELECT member_id, display_name, joined_on
FROM members
ORDER BY joined_on DESC, member_id DESC
LIMIT 5;

-- Q02 | 기본 조회 | 90분 이상인 세션을 소요 시간 내림차순으로 조회한다.
SELECT session_id, title, duration_minutes
FROM study_sessions
WHERE duration_minutes >= 90
ORDER BY duration_minutes DESC, session_id;

-- Q03 | 기본 조회 | 제목에 'SQL'이 들어간 세션을 찾는다.
SELECT session_id, title, starts_at
FROM study_sessions
WHERE title LIKE '%SQL%'
ORDER BY starts_at, session_id;

-- Q04 | 기본 조회 | 11월에 열리는 SQL 주제 세션을 시간순으로 조회한다.
SELECT session_id, title, starts_at
FROM study_sessions
WHERE topic_id = 1
  AND starts_at >= '2026-11-01 00:00'
  AND starts_at <  '2026-12-01 00:00'
ORDER BY starts_at, session_id;

-- Q05 | INNER JOIN | 세션 목록에 각 주제 이름을 붙인다.
SELECT s.session_id, t.topic_name, s.title, s.starts_at
FROM study_sessions AS s
INNER JOIN topics AS t ON t.topic_id = s.topic_id
ORDER BY s.starts_at, s.session_id;

-- Q06 | INNER JOIN | SQL JOIN 실습 세션의 유효 신청 명단을 조회한다.
SELECT m.member_id, m.display_name, r.applied_on, r.status
FROM registrations AS r
INNER JOIN members AS m ON m.member_id = r.member_id
WHERE r.session_id = 4
  AND r.status IN ('registered', 'attended')
ORDER BY r.applied_on, m.member_id;

-- Q07 | INNER JOIN | 김나래 회원의 신청 이력을 세션·주제와 함께 확인한다.
SELECT s.starts_at, t.topic_name, s.title, r.status
FROM registrations AS r
INNER JOIN study_sessions AS s ON s.session_id = r.session_id
INNER JOIN topics AS t ON t.topic_id = s.topic_id
WHERE r.member_id = 1
ORDER BY s.starts_at, s.session_id;

-- Q08 | LEFT JOIN | 신청 이력이 한 건도 없는 회원을 찾는다.
SELECT m.member_id, m.display_name, m.joined_on
FROM members AS m
LEFT JOIN registrations AS r ON r.member_id = m.member_id
WHERE r.session_id IS NULL
ORDER BY m.member_id;

-- Q09 | 집계 | 예정 세션의 유효 신청 수와 남은 좌석 수를 계산한다.
-- 기준 시각은 2026-11-28 00:00이다. ON에서 취소를 제외해 신청 0건도 집계한다.
SELECT s.session_id, s.title, s.capacity,
       COUNT(r.member_id) AS registered_count,
       s.capacity - COUNT(r.member_id) AS seats_left
FROM study_sessions AS s
LEFT JOIN registrations AS r
    ON r.session_id = s.session_id AND r.status = 'registered'
WHERE s.starts_at >= '2026-11-28 00:00'
GROUP BY s.session_id, s.title, s.capacity, s.starts_at
ORDER BY s.starts_at, s.session_id;

-- Q10 | 집계 | 회원별로 출석한 세션의 예정 시간을 합산한다.
SELECT m.member_id, m.display_name, SUM(s.duration_minutes) AS total_minutes
FROM registrations AS r
INNER JOIN members AS m ON m.member_id = r.member_id
INNER JOIN study_sessions AS s ON s.session_id = r.session_id
WHERE r.status = 'attended'
GROUP BY m.member_id, m.display_name
ORDER BY total_minutes DESC, m.member_id;

-- Q11 | 집계 | 주제별 세션 수와 평균 소요 시간을 계산한다.
SELECT t.topic_name,
       COUNT(s.session_id) AS session_count,
       ROUND(AVG(s.duration_minutes), 1) AS avg_minutes
FROM topics AS t
INNER JOIN study_sessions AS s ON s.topic_id = t.topic_id
GROUP BY t.topic_id, t.topic_name
ORDER BY avg_minutes DESC, t.topic_id;

-- Q12 | 서브쿼리 | 전체 평균보다 오래 걸리는 세션을 찾는다.
SELECT session_id, title, duration_minutes
FROM study_sessions
WHERE duration_minutes > (SELECT AVG(duration_minutes) FROM study_sessions)
ORDER BY duration_minutes DESC, session_id;

-- Q13 | 수정 | SQL JOIN 실습에서 박지후 회원의 출석을 반영한다.
-- SQLite 3.35.0 이상: RETURNING으로 수정한 행의 새 상태를 표시한다.
UPDATE registrations
SET status = 'attended'
WHERE session_id = 4 AND member_id = 3 AND status = 'registered'
RETURNING session_id, member_id, status;

-- Q14 | 삭제 | Python 파일 입출력 세션에 잘못 등록된 취소 기록 한 건을 삭제한다.
-- SQLite 3.35.0 이상: RETURNING으로 삭제한 행의 이전 상태를 표시한다.
DELETE FROM registrations
WHERE session_id = 13 AND member_id = 10 AND status = 'cancelled'
RETURNING session_id, member_id, status;

-- Q15 | 인덱스 | 같은 주제 안에서 시작 시각 범위를 검색하는 Q04를 지원한다.
CREATE INDEX IF NOT EXISTS idx_study_sessions_topic_starts_at
    ON study_sessions (topic_id, starts_at);
