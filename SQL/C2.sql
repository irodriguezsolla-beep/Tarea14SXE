SELECT
    c.name AS cliente,
    COUNT(facturas.id) AS numero_facturas,
    SUM(facturas.amount_untaxed) AS total_sin_iva,
    SUM(facturas.amount_total) AS total_con_iva,
    CURRENT_DATE - MAX(facturas.invoice_date) AS dias_desde_ultima_factura
FROM account_move AS facturas
         LEFT JOIN res_partner AS c
                   ON facturas.partner_id = c.id
WHERE facturas.move_type = 'out_invoice'
  AND facturas.state = 'posted'
  AND facturas.company_id = 1
GROUP BY c.id, c.name
HAVING COUNT(c.id) > 2
ORDER BY total_con_iva DESC;