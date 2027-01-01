CREATE OR REPLACE VIEW analytics.customer_rfm AS  WITH customer_orders AS (
         SELECT c.customer_unique_id,
            (max((o.order_purchase_timestamp)::timestamp without time zone))::date AS last_purchase_date,
            count(DISTINCT o.order_id) AS frequency,
            COALESCE(sum(p.payment_value), (0)::double precision) AS monetary_value
           FROM ((raw.olist_orders_dataset o
             JOIN raw.olist_customers_dataset c ON ((o.customer_id = c.customer_id)))
             LEFT JOIN raw.olist_order_payments_dataset p ON ((o.order_id = p.order_id)))
          GROUP BY c.customer_unique_id
        ), rfm_scores AS (
         SELECT customer_orders.customer_unique_id,
            customer_orders.last_purchase_date,
            customer_orders.frequency,
            customer_orders.monetary_value,
            ('2018-10-18'::date - customer_orders.last_purchase_date) AS recency_days,
            ntile(5) OVER (ORDER BY ('2018-10-18'::date - customer_orders.last_purchase_date) DESC) AS r_score,
            ntile(5) OVER (ORDER BY customer_orders.frequency) AS f_score,
            ntile(5) OVER (ORDER BY customer_orders.monetary_value) AS m_score
           FROM customer_orders
        )
 SELECT customer_unique_id,
    last_purchase_date,
    frequency,
    monetary_value,
    recency_days,
    r_score,
    f_score,
    m_score,
        CASE
            WHEN ((r_score >= 4) AND (f_score >= 4) AND (m_score >= 4)) THEN 'Champions'::text
            WHEN ((r_score >= 3) AND (f_score >= 3)) THEN 'Loyal Customers'::text
            WHEN ((r_score >= 4) AND (f_score <= 2)) THEN 'Potential Loyalists'::text
            WHEN ((r_score <= 2) AND (f_score >= 3)) THEN 'At Risk'::text
            WHEN ((r_score <= 2) AND (f_score <= 2)) THEN 'Lost Customers'::text
            ELSE 'Others'::text
        END AS customer_segment
   FROM rfm_scores;;
CREATE OR REPLACE VIEW analytics.delivery_delay_summary AS  SELECT round(avg((EXTRACT(epoch FROM ((order_delivered_customer_date)::timestamp without time zone - (order_estimated_delivery_date)::timestamp without time zone)) / (86400)::numeric)), 2) AS average_delay_days
   FROM raw.olist_orders_dataset
  WHERE ((order_status = 'delivered'::text) AND (order_delivered_customer_date IS NOT NULL) AND (order_estimated_delivery_date IS NOT NULL) AND ((order_delivered_customer_date)::timestamp without time zone > (order_estimated_delivery_date)::timestamp without time zone));;
CREATE OR REPLACE VIEW analytics.delivery_performance AS  SELECT order_status,
    count(*) AS total_orders,
    count(order_delivered_customer_date) AS delivered_orders,
    count(*) FILTER (WHERE ((order_delivered_customer_date)::timestamp without time zone <= (order_estimated_delivery_date)::timestamp without time zone)) AS on_time_orders,
    count(*) FILTER (WHERE ((order_delivered_customer_date)::timestamp without time zone > (order_estimated_delivery_date)::timestamp without time zone)) AS delayed_orders
   FROM raw.olist_orders_dataset
  WHERE ((order_status = 'delivered'::text) AND (order_delivered_customer_date IS NOT NULL) AND (order_estimated_delivery_date IS NOT NULL))
  GROUP BY order_status;;
CREATE OR REPLACE VIEW analytics.monthly_delivery_performance AS  SELECT (date_trunc('month'::text, (order_purchase_timestamp)::timestamp without time zone))::date AS purchase_month,
    count(*) AS total_delivered_orders,
    count(*) FILTER (WHERE ((order_delivered_customer_date)::timestamp without time zone <= (order_estimated_delivery_date)::timestamp without time zone)) AS on_time_orders,
    count(*) FILTER (WHERE ((order_delivered_customer_date)::timestamp without time zone > (order_estimated_delivery_date)::timestamp without time zone)) AS delayed_orders
   FROM raw.olist_orders_dataset
  WHERE ((order_status = 'delivered'::text) AND (order_purchase_timestamp IS NOT NULL) AND (order_delivered_customer_date IS NOT NULL) AND (order_estimated_delivery_date IS NOT NULL))
  GROUP BY ((date_trunc('month'::text, (order_purchase_timestamp)::timestamp without time zone))::date)
  ORDER BY ((date_trunc('month'::text, (order_purchase_timestamp)::timestamp without time zone))::date);;
CREATE OR REPLACE VIEW analytics.monthly_revenue AS  SELECT (date_trunc('month'::text, (o.order_purchase_timestamp)::timestamp without time zone))::date AS purchase_month,
    count(DISTINCT o.order_id) AS total_orders,
    round((sum(p.payment_value))::numeric, 2) AS monthly_revenue,
    round((avg(p.payment_value))::numeric, 2) AS average_payment_value
   FROM (raw.olist_orders_dataset o
     JOIN raw.olist_order_payments_dataset p ON ((o.order_id = p.order_id)))
  GROUP BY ((date_trunc('month'::text, (o.order_purchase_timestamp)::timestamp without time zone))::date)
  ORDER BY ((date_trunc('month'::text, (o.order_purchase_timestamp)::timestamp without time zone))::date);;
CREATE OR REPLACE VIEW analytics.payment_summary AS  SELECT payment_type,
    count(*) AS total_payments,
    round((sum(payment_value))::numeric, 2) AS total_payment_value,
    round((avg(payment_value))::numeric, 2) AS average_payment_value,
    round((((count(*))::numeric * 100.0) / sum(count(*)) OVER ()), 2) AS payment_percentage
   FROM raw.olist_order_payments_dataset
  GROUP BY payment_type;;
CREATE OR REPLACE VIEW analytics.product_performance AS  SELECT t.product_category_name,
    count(DISTINCT oi.order_id) AS total_orders,
    count(oi.order_item_id) AS total_items_sold,
    round((sum(oi.price))::numeric, 2) AS total_revenue,
    round((avg(oi.price))::numeric, 2) AS average_price
   FROM ((raw.olist_order_items_dataset oi
     JOIN raw.olist_products_dataset p ON ((oi.product_id = p.product_id)))
     LEFT JOIN raw.product_category_name_translation t ON ((p.product_category_name = t.product_category_name)))
  GROUP BY t.product_category_name
  ORDER BY (round((sum(oi.price))::numeric, 2)) DESC;;
CREATE OR REPLACE VIEW analytics.state_delivery_performance AS  SELECT c.customer_state,
    count(*) AS total_delivered_orders,
    count(*) FILTER (WHERE (o.order_delivered_customer_date <= o.order_estimated_delivery_date)) AS on_time_orders,
    count(*) FILTER (WHERE (o.order_delivered_customer_date > o.order_estimated_delivery_date)) AS delayed_orders,
    round((((count(*) FILTER (WHERE (o.order_delivered_customer_date > o.order_estimated_delivery_date)))::numeric * 100.0) / (count(*))::numeric), 2) AS delay_percentage
   FROM (raw.olist_orders_dataset o
     JOIN raw.olist_customers_dataset c ON ((o.customer_id = c.customer_id)))
  WHERE ((o.order_status = 'delivered'::text) AND (o.order_delivered_customer_date IS NOT NULL) AND (o.order_estimated_delivery_date IS NOT NULL))
  GROUP BY c.customer_state;;
