SELECT
    m.menu_item_id,
    m.menu_item_name,
    m.menu_type,
    m.truck_brand_name,
    COUNT(DISTINCT od.order_id) AS order_count,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.price) AS total_revenue,
    ROUND(SUM(od.price) / NULLIF(SUM(od.quantity), 0), 2) AS avg_price_per_unit,
    RANK() OVER (ORDER BY SUM(od.price) DESC) AS revenue_rank
FROM {{ ref('raw_pos_order_detail') }} od
JOIN {{ ref('raw_pos_menu') }} m
    ON od.menu_item_id = m.menu_item_id
GROUP BY m.menu_item_id, m.menu_item_name, m.menu_type, m.truck_brand_name
