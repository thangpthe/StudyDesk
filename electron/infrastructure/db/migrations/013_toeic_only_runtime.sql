-- TOEIC-only runtime transition.
-- Historical non-TOEIC rows remain in place for backup/recovery; only their
-- runtime activation flags are changed. No user content is deleted.
UPDATE datasets
SET status = 'archived'
WHERE module <> 'toeic' AND status = 'active';

UPDATE exam_rules
SET is_active = 0
WHERE module <> 'toeic' AND is_active = 1;
