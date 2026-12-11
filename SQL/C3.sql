SELECT
    emp.id,
    emp.name AS empresa,
    emp.email
FROM res_partner AS emp
WHERE emp.is_company = true
  AND NOT EXISTS (
    SELECT 1
    FROM account_move AS facturas
    WHERE facturas.partner_id = emp.id
      AND facturas.move_type IN ('out_invoice', 'out_refund', 'in_invoice', 'in_refund')
)
ORDER BY emp.name ASC;