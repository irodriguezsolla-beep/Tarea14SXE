UPDATE res_partner
SET email = REPLACE(email, '@example.com', '@gemini-nuevo.es')
WHERE id = (
    SELECT id
    FROM res_partner
    WHERE name = 'Gemini Furniture' AND is_company = TRUE
    LIMIT 1
    )
   OR parent_id = (
SELECT id
FROM res_partner
WHERE name = 'Gemini Furniture' AND is_company = TRUE
    LIMIT 1
    );