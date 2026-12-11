SELECT
    default_code AS referencia,
    COALESCE(name->>'es_ES', name->>'en_US') AS nombre_producto,
    list_price AS precio_venta
FROM product_template
ORDER BY list_price DESC;