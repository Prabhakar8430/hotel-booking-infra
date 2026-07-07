SELECT setseed(0.42);

WITH orgs AS (
    SELECT gen_random_uuid() AS org_id
    FROM generate_series(1, 5)
),
org_list AS (
    SELECT array_agg(org_id) AS ids FROM orgs
),
cities AS (
    SELECT unnest(ARRAY['delhi','mumbai','bangalore','pune','hyderabad','nagpur']) AS city
),
statuses AS (
    SELECT unnest(ARRAY['confirmed','cancelled','completed','pending']) AS status
),
generated AS (
    SELECT
        gen_random_uuid()                                            AS id,
        (SELECT ids[1 + floor(random() * array_length(ids,1))::int] FROM org_list) AS org_id,
        'HTL-' || lpad((floor(random()*500) + 1)::text, 4, '0')      AS hotel_id,
        (SELECT city FROM cities ORDER BY random() LIMIT 1)          AS city,
        (CURRENT_DATE - (floor(random()*90))::int)                    AS checkin_date,
        (CURRENT_DATE - (floor(random()*90))::int + (1 + floor(random()*5))::int) AS checkout_date,
        round((500 + random() * 15000)::numeric, 2)                  AS amount,
        (SELECT status FROM statuses ORDER BY random() LIMIT 1)      AS status,
        now() - (floor(random()*90) || ' days')::interval
            - (floor(random()*24) || ' hours')::interval             AS created_at
    FROM generate_series(1, 150)
)
INSERT INTO hotel_bookings (id, org_id, hotel_id, city, checkin_date, checkout_date, amount, status, created_at)
SELECT id, org_id, hotel_id, city, checkin_date, checkout_date, amount, status, created_at
FROM generated;

INSERT INTO booking_events (booking_id, event_type, payload, created_at)
SELECT
    b.id,
    (ARRAY['created','payment_received','confirmed','checked_in','checked_out','cancelled'])[1 + floor(random()*6)::int],
    jsonb_build_object('note', 'auto-generated seed event', 'amount', b.amount),
    b.created_at + (floor(random()*48) || ' hours')::interval
FROM hotel_bookings b
CROSS JOIN LATERAL generate_series(1, 1 + floor(random()*3)::int)
WHERE random() < 0.6;

INSERT INTO hotel_bookings (org_id, hotel_id, city, checkin_date, checkout_date, amount, status, created_at)
SELECT
    (SELECT org_id FROM hotel_bookings ORDER BY random() LIMIT 1),
    'HTL-DELHI-' || i,
    'delhi',
    CURRENT_DATE - (i % 10),
    CURRENT_DATE - (i % 10) + 2,
    round((1000 + random() * 8000)::numeric, 2),
    (ARRAY['confirmed','cancelled','completed','pending'])[1 + floor(random()*4)::int],
    now() - (i || ' days')::interval
FROM generate_series(1, 25) AS i;