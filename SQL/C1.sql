SELECT
    p.name AS clientes,
    e.name AS empresa,
    COALESCE(c.name->>'es_ES', c.name->>'en_US') AS pais_empresa
FROM res_partner p
         JOIN res_partner e ON p.parent_id = e.id
         LEFT JOIN res_country c ON e.country_id = c.id
WHERE p.is_company = FALSE
ORDER BY e.name ASC;