SELECT order_id,status,
CASE
  WHEN status = 'Complete'THEN 'Selesai'
  WHEN status = 'Shipped' THEN 'Dikirim'
  WHEN status = 'Processing' THEN 'Diproses'
  WHEN status = 'Cancelled' THEN 'Dibatalkan'
  WHEN status = 'Returned'THEN 'Dikembalikan'
  ELSE 'Status Lain'
 END AS status_category 
FROM  `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT order_id,num_of_item,
CASE
  WHEN num_of_item <= 2 THEN 'SEDIKIT'
  WHEN num_of_item <= 4 THEN 'sedang'
  ELSE 'BANYAK'
END AS item_category
FROM  `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;
-- berapa banyak order yang masuk kategori sedikit, sedang, dan banyak
-- berapa banyak order yang masuk kategori sedikit, sedang, dan banyak?
SELECT
  item_category,
  COUNT(DISTINCT order_id) AS total_order
FROM
(
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
)
GROUP BY 1;

-- CTE
WITH 
cek_category AS (
SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
  END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
)

SELECT
  item_category,
  COUNT(DISTINCT order_id) AS total_order
FROM cek_category
GROUP BY 1;
---------------------------

SELECT order_id, status, num_of_item,
CASE
  WHEN status = 'Complete' AND num_of_item > 3 THEN 'Complete-banyak item'
  WHEN status = 'Complete' THEN 'Complete-sedikit item'
  ELSE 'Status Lain'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT order_id, status, num_of_item,
CASE
  --WHEN status = 'Complete' num_of_item > 3 THEN 'Complete-banyak item'
  WHEN status = 'Complete' THEN 'Complete-sedikit item'
  ELSE 'Status Lain'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT
  order_id,
  status,
  CASE
    -- WHEN status = 'Complete' OR status = 'Shipped' THEN 'Order Selesai/Dikirim'
    -- WHEN status = 'Cancelled'OR status = 'Returned' THEN 'Order Bermasalah'
    WHEN status IN ('Complete','Shipped') THEN 'Order Selesai/Dikirim'
    WHEN status IN ('Cancelled','Returned') THEN 'Order Bermasalah' 
    ELSE 'Dalam Proses'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;
-----
SELECT
  status,
  COUNT(DISTINCT order_id) AS total_order,
  CASE WHEN COUNT(DISTINCT order_id)>=20000 THEN 'Banyak'
  ELSE 'Sedikit'
  END category
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY 1;

----JOIN
SELECT 
  o.order_id,
  o.status,
  u.first_name,
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` o
INNER JOIN`bigquery-public-data.thelook_ecommerce.users` u
ON o.user_id = u.id
LIMIT 10;

-----
SELECT 
  o.user_id,
  o.order_id, 
  o.status, 
  u.first_name, 
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` o
INNER JOIN (SELECT id AS user_id, first_name, last_name FROM `bigquery-public-data.thelook_ecommerce.users`) u
ON o.user_id = u.user_id
LIMIT 10;

----
----latihan
SELECT
  o.order_id,
  u.first_name,
  u.last_name,
  o.status,
  CASE
    WHEN o.status = 'Complete' THEN 'Selesai'
    WHEN o.status = 'Shipped' THEN 'Dalam Pengiriman'
    WHEN o.status = 'Processing' THEN 'Diproses'
    WHEN o.status = 'Cancelled' THEN 'Dibatalkan'
    ELSE 'Lainnya'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders` o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id;