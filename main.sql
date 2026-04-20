SELECT 
    o.order_id, 
    o.customer_id, 
    c.customer_name, 
    p.product_id, 
    p.product_name, 
    oi.order_item_id, 
    oi.product_id, 
    oi.quantity, 
    oi.unit_price, 
    SUM(oi.quantity * oi.unit_price) AS total_cost
FROM 
    orders o
INNER JOIN 
    customers c ON o.customer_id = c.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
INNER JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date > '2020-01-01'
    AND c.country = 'USA'
    AND p.product_category = 'Electronics'
GROUP BY 
    o.order_id, 
    o.customer_id, 
    c.customer_name, 
    p.product_id, 
    p.product_name, 
    oi.order_item_id, 
    oi.product_id, 
    oi.quantity, 
    oi.unit_price
ORDER BY 
    o.order_id, 
    oi.order_item_id
LIMIT 100;

SELECT 
    p.product_id, 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity
FROM 
    products p
INNER JOIN 
    order_items oi ON p.product_id = oi.product_id
INNER JOIN 
    orders o ON oi.order_id = o.order_id
WHERE 
    o.order_date > '2020-01-01'
    AND p.product_category = 'Electronics'
GROUP BY 
    p.product_id, 
    p.product_name
ORDER BY 
    total_quantity DESC
LIMIT 10;

SELECT 
    c.customer_id, 
    c.customer_name, 
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM 
    customers c
INNER JOIN 
    orders o ON c.customer_id = o.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
WHERE 
    o.order_date > '2020-01-01'
    AND c.country = 'USA'
GROUP BY 
    c.customer_id, 
    c.customer_name
ORDER BY 
    total_spent DESC
LIMIT 10;

SELECT 
    o.order_id, 
    o.customer_id, 
    c.customer_name, 
    p.product_id, 
    p.product_name, 
    oi.order_item_id, 
    oi.product_id, 
    oi.quantity, 
    oi.unit_price
FROM 
    orders o
INNER JOIN 
    customers c ON o.customer_id = c.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
INNER JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date > '2020-01-01'
    AND c.country = 'USA'
    AND p.product_category = 'Electronics'
    AND oi.quantity > 5;

SELECT 
    p.product_id, 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity
FROM 
    products p
INNER JOIN 
    order_items oi ON p.product_id = oi.product_id
INNER JOIN 
    orders o ON oi.order_id = o.order_id
WHERE 
    o.order_date > '2020-01-01'
    AND p.product_category = 'Electronics'
    AND oi.quantity > 5
GROUP BY 
    p.product_id, 
    p.product_name
ORDER BY 
    total_quantity DESC
LIMIT 10;

SELECT 
    o.order_id, 
    o.customer_id, 
    c.customer_name, 
    p.product_id, 
    p.product_name, 
    oi.order_item_id, 
    oi.product_id, 
    oi.quantity, 
    oi.unit_price
FROM 
    orders o
INNER JOIN 
    customers c ON o.customer_id = c.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
INNER JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date > '2020-01-01'
    AND c.country = 'USA'
    AND p.product_category = 'Electronics'
    AND oi.quantity > 10;

SELECT 
    c.customer_id, 
    c.customer_name, 
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM 
    customers c
INNER JOIN 
    orders o ON c.customer_id = o.customer_id
INNER JOIN 
    order_items oi ON o.order_id = oi.order_id
WHERE 
    o.order_date > '2020-01-01'
    AND c.country = 'USA'
    AND oi.quantity > 10
GROUP BY 
    c.customer_id, 
    c.customer_name
ORDER BY 
    total_spent DESC
LIMIT 10;