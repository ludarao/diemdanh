BEGIN;
ALTER TABLE class_viewers ADD COLUMN IF NOT EXISTS can_edit_location boolean NOT NULL DEFAULT false;
INSERT INTO schema_migrations(version) VALUES('006_location_permission') ON CONFLICT DO NOTHING;
COMMIT;
