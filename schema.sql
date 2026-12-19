-- TidySpace: reference schema for the "tickets" data
-- The current app stores tickets in the browser's localStorage (key prefix "civicgrid_tickets:").
-- This SQL shows the equivalent relational design if you move to a real database (MySQL/PostgreSQL/SQLite).

CREATE TABLE problem_types (
    id     VARCHAR(20) PRIMARY KEY,
    label  VARCHAR(50) NOT NULL,
    icon   VARCHAR(10)
);

CREATE TABLE tickets (
    id                VARCHAR(10) PRIMARY KEY,          -- e.g. TS-A1B2C3
    reporter_name     VARCHAR(100) NOT NULL,
    reporter_age      INT,
    reporter_email    VARCHAR(150) NOT NULL,            -- verified by OTP via EmailJS
    location          VARCHAR(255) NOT NULL,
    problem_type_id   VARCHAR(20) NOT NULL REFERENCES problem_types(id),
    description       TEXT NOT NULL,
    photo             TEXT,                             -- image (data URL / file path)
    status            VARCHAR(10) NOT NULL DEFAULT 'pending',  -- pending | resolved
    created_at        BIGINT NOT NULL,                  -- epoch milliseconds
    deadline          BIGINT NOT NULL,                  -- created_at + 60 minutes (SLA)
    resolved_at       BIGINT,
    resolved_photo    TEXT                              -- proof photo uploaded by authority
);

INSERT INTO problem_types (id, label, icon) VALUES
 ('pothole','Pothole','🕳️'),
 ('streetlight','Streetlight','💡'),
 ('garbage','Garbage','🗑️'),
 ('water','Water leakage','💧'),
 ('drainage','Drainage block','🌊'),
 ('electrical','Electrical hazard','⚡'),
 ('signal','Traffic signal','🚦'),
 ('other','Other','📍');

-- Useful queries
-- Pending tickets:   SELECT * FROM tickets WHERE status='pending' ORDER BY created_at DESC;
-- Overdue tickets:   SELECT * FROM tickets WHERE status='pending' AND deadline < (UNIX_TIMESTAMP()*1000);
-- Resolved tickets:  SELECT * FROM tickets WHERE status='resolved';
