ALTER TABLE users
  ADD COLUMN username VARCHAR(32) NULL AFTER email;

UPDATE users
SET username = CONCAT(
  LEFT(
    COALESCE(
      NULLIF(
        REGEXP_REPLACE(
          REGEXP_REPLACE(LOWER(SUBSTRING_INDEX(email, '@', 1)), '[^a-z0-9._-]', ''),
          '^[^a-z0-9]+',
          ''
        ),
        ''
      ),
      'user'
    ),
    21
  ),
  '-',
  id
);

ALTER TABLE users
  MODIFY COLUMN username VARCHAR(32) NOT NULL,
  ADD UNIQUE KEY users_username_unique (username);
