CREATE OR REPLACE VIEW public.vw_pizza_operations_summary AS
SELECT
    k.order_id,
    k.order_date,
    k.order_time,
    EXTRACT(HOUR FROM k.order_time)::INTEGER AS order_hour,
    k.oven_id,
    k.chefs_on_duty::INTEGER AS chefs_on_duty,
    k.ingredient_shortage,
    ROUND(
        (EXTRACT(
            EPOCH FROM (
                CASE
                    WHEN k.prep_start_time < k.order_time
                        THEN (k.prep_start_time + INTERVAL '24 hours') - k.order_time
                    ELSE k.prep_start_time - k.order_time
                END
            )
        ) / 60.0)::NUMERIC,
        2
    ) AS queue_wait_mins,
    ROUND((EXTRACT(EPOCH FROM (k.oven_entry_time - k.prep_start_time)) / 60.0)::NUMERIC, 2) AS prep_mins,
    d.driver_id,
    d.traffic_status,
    d.distance_km,
    ROUND(
        (EXTRACT(
            EPOCH FROM (
                CASE
                    WHEN d.delivery_time < d.dispatch_time
                        THEN (d.delivery_time + INTERVAL '24 hours') - d.dispatch_time
                    ELSE d.delivery_time - d.dispatch_time
                END
            )
        ) / 60.0)::NUMERIC,
        2
    ) AS delivery_mins,
    COALESCE(oi.order_revenue, 0)::NUMERIC(12, 2) AS order_revenue
FROM public.kitchen_operations k
LEFT JOIN public.delivery_logistics d
    ON k.order_id = d.order_id
LEFT JOIN (
    SELECT
        order_id,
        SUM(unit_price * quantity) AS order_revenue
    FROM public.order_items
    GROUP BY order_id
) oi
    ON k.order_id = oi.order_id;
