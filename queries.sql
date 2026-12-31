-- Setup: create the table
CREATE TABLE inquiries (
  id         serial PRIMARY KEY,
  name       text,
  email      text,
  service    text,
  message    text,
  created_at timestamptz DEFAULT now()
);

-- 1. How many inquiries came in for each service?
SELECT service, COUNT(*)
FROM inquiries
GROUP BY service;

-- 2. Repair: blank messages saved as empty text before the workflow was fixed
-- Check first
SELECT * FROM inquiries WHERE message = '';

-- Then update
UPDATE inquiries
SET message = NULL
WHERE message = '';
