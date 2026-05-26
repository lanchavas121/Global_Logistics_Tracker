-- 1. Insert Hub Warehouses
INSERT INTO warehouses (name, city, country, capacity_sqft) VALUES
('EuroHub Alpha', 'Frankfurt', 'Germany', 150000),
('Pacific Gateway', 'Seattle', 'USA', 220000),
('Asia East Transit', 'Singapore', 'Singapore', 180000);

-- 2. Insert Active Shipments
INSERT INTO shipments (tracking_number, sender_name, recipient_name) VALUES
('TRK-99212-X', 'TechCorp Industries', 'Global Retail Ltd'),
('TRK-44103-Y', 'BioMed Supplies', 'Central Hospital'),
('TRK-11054-Z', 'AutoParts Global', 'Euro Mechanics');

-- 3. Insert Transit Legs (The Route Paths)
-- Shipment 1: Singapore -> Frankfurt -> Seattle
INSERT INTO transit_legs (shipment_id, origin_warehouse_id, destination_warehouse_id, transport_type, estimated_arrival) VALUES
(1, 3, 1, 'Air', '2026-06-01 14:00:00'),
(1, 1, 2, 'Sea', '2026-06-15 09:30:00');

-- Shipment 2: Seattle -> Frankfurt
INSERT INTO transit_legs (shipment_id, origin_warehouse_id, destination_warehouse_id, transport_type, estimated_arrival) VALUES
(2, 2, 1, 'Air', '2026-05-28 18:00:00');

-- 4. Insert Historical Status Logs
INSERT INTO status_logs (shipment_id, status, current_location) VALUES
(1, 'In Transit', 'Departed Singapore Air Cargo Terminal'),
(1, 'Delayed', 'Delayed at Frankfurt Customs due to paperwork'),
(2, 'In Transit', 'Left Seattle Hub, crossing Atlantic');