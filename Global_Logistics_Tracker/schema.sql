-- 1. Create the Warehouses table
CREATE TABLE warehouses (
    warehouse_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    capacity_sqft INTEGER
);

-- 2. Create the Shipments table
CREATE TABLE shipments (
    shipment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    tracking_number TEXT UNIQUE NOT NULL,
    sender_name TEXT NOT NULL,
    recipient_name TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create the Transit Legs table
CREATE TABLE transit_legs (
    leg_id INTEGER PRIMARY KEY AUTOINCREMENT,
    shipment_id INTEGER NOT NULL,
    origin_warehouse_id INTEGER NOT NULL,
    destination_warehouse_id INTEGER NOT NULL,
    transport_type TEXT CHECK(transport_type IN ('Air', 'Sea', 'Land')),
    estimated_arrival TIMESTAMP,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    FOREIGN KEY (origin_warehouse_id) REFERENCES warehouses(warehouse_id),
    FOREIGN KEY (destination_warehouse_id) REFERENCES warehouses(warehouse_id)
);

-- 4. Create the Status Logs table for history
CREATE TABLE status_logs (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    shipment_id INTEGER NOT NULL,
    status TEXT CHECK(status IN ('In Transit', 'Delayed', 'Delivered')),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    current_location TEXT,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);