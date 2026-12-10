-- Run after schema-java11.sql in the intended test database.
-- Adds a non-negative seat constraint when no equivalent check exists.
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conrelid = 'udhetimet'::regclass
      AND contype = 'c'
      AND pg_get_constraintdef(oid) ~* 'vende\s*>=\s*0'
  ) THEN
    ALTER TABLE udhetimet
      ADD CONSTRAINT udhetimet_vende_nonnegative CHECK (vende >= 0);
  END IF;
END;
$$;
