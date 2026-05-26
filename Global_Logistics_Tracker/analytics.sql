-- Use a CTE (Common Table Expression) to rank updates chronologically per shipment
WITH RankedLogs AS (
    SELECT
        sl.shipment_id,
        s.tracking_number,
        sl.status,
        sl.current_location,
        sl.updated_at,
        -- ROW_NUMBER assigns '1' to the newest log entry for each shipment id
        ROW_NUMBER() OVER (
            PARTITION BY sl.shipment_id
            ORDER BY sl.updated_at DESC
        ) as log_rank
    FROM status_logs sl
    JOIN shipments s ON sl.shipment_id = s.shipment_id
)
-- Select only the rows where the rank is 1 (the absolute latest update)
SELECT
    tracking_number,
    status,
    current_location,
    updated_at
FROM RankedLogs
WHERE log_rank = 1;
