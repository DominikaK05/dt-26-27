SELECT
    p.product_id,
    p.product_name,
    p.unit,
    p.price,
    p.category_id,
    p.supplier_id
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('sdim_categories') }} c ON c.category_id = p.category_id
LEFT JOIN {{ ref('bridge_suppliers') }} s ON s.supplier_id = p.supplier_id
