-- 스터디 신청·출석 관리 | SQLite 3.37.0 이상
-- SQLite 전용: 현재 연결의 외래 키 검사를 활성화한다.
PRAGMA foreign_keys = ON;

BEGIN;

-- SQLite 전용: STRICT는 각 열에 선언한 자료형을 검사한다.
-- SQLite 날짜 함수로 날짜와 시각 문자열의 형식을 검증한다.
CREATE TABLE members (
    member_id    INTEGER PRIMARY KEY,
    display_name TEXT NOT NULL CHECK (length(trim(display_name)) > 0),
    email        TEXT NOT NULL COLLATE NOCASE UNIQUE,
    joined_on    TEXT NOT NULL CHECK (date(joined_on, '+0 days') IS joined_on)
) STRICT;

CREATE TABLE topics (
    topic_id   INTEGER PRIMARY KEY,
    topic_name TEXT NOT NULL UNIQUE CHECK (length(trim(topic_name)) > 0)
) STRICT;

CREATE TABLE study_sessions (
    session_id       INTEGER PRIMARY KEY,
    topic_id         INTEGER NOT NULL REFERENCES topics (topic_id),
    title            TEXT NOT NULL CHECK (length(trim(title)) > 0),
    starts_at        TEXT NOT NULL
        CHECK (strftime('%Y-%m-%d %H:%M', starts_at, '+0 minutes') IS starts_at),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    capacity         INTEGER NOT NULL CHECK (capacity > 0)
) STRICT;

CREATE TABLE registrations (
    session_id INTEGER NOT NULL REFERENCES study_sessions (session_id),
    member_id  INTEGER NOT NULL REFERENCES members (member_id),
    applied_on TEXT NOT NULL CHECK (date(applied_on, '+0 days') IS applied_on),
    status     TEXT NOT NULL DEFAULT 'registered'
        CHECK (status IN ('registered', 'attended', 'cancelled')),
    PRIMARY KEY (session_id, member_id)
) STRICT;

COMMIT;
