import os
import sqlite3
import random
from datetime import datetime, timedelta
from faker import Faker

fake = Faker()

# ==============================================================================
# 1. DATABASE CONNECTION & AUTOMATIC PATHING
# ==============================================================================
current_dir = os.path.dirname(os.path.abspath(__file__))
db_path = os.path.join(current_dir, "logistics.db")

print(f"Connecting to database at: {db_path}")
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

# ==============================================================================
# 2. THE FORCE CLEAR PROTOCOL (Eliminates UNIQUE Constraint Failures)
# ==============================================================================
print("Cleaning out old records for a clean generation cycle...")
cursor.execute("DELETE FROM status_logs;")
cursor.execute("DELETE FROM transit_legs;")
cursor.execute("DELETE FROM shipments;")
cursor.execute("DELETE FROM warehouses;")
conn.commit()

print("🚀 Starting fresh data generation pipeline...")

# ==============================================================================
# 3. GENERATE WAREHOUSES
# ==============================================================================
warehouses_data = []
for _ in range(10):
    warehouses_data.append((
        f"{fake.city()} Logistics Center",
        fake.city(),
        fake.country(),
        random.randint(50000, 300000)
    ))

cursor.executemany("""
    INSERT INTO warehouses (name, city, country, capacity_sqft) 
    VALUES (?, ?, ?, ?);
""", warehouses_data)

cursor.execute("SELECT warehouse_id FROM warehouses;")
all_warehouse_ids = [row[0] for row in cursor.fetchall()]

# ==============================================================================
# 4. GENERATE SHIPMENTS
# ==============================================================================
shipments_data = []
for _ in range(1000):
    tracking_num = f"TRK-{random.randint(10000, 99999)}-{random.choice(['A','B','C','X','Y','Z'])}"
    shipments_data.append((
        tracking_num,
        fake.company(),
        fake.name()
    ))

cursor.executemany("""
    INSERT INTO shipments (tracking_number, sender_name, recipient_name) 
    VALUES (?, ?, ?);
""", shipments_data)

cursor.execute("SELECT shipment_id FROM shipments;")
all_shipment_ids = [row[0] for row in cursor.fetchall()]

# ==============================================================================
# 5. GENERATE TRANSIT LEGS & STATUS LOGS
# ==============================================================================
legs_data = []
logs_data = []
base_time = datetime.now() - timedelta(days=30)

for shipment_id in all_shipment_ids:
    origin = random.choice(all_warehouse_ids)
    destination = random.choice(all_warehouse_ids)
    while destination == origin:
        destination = random.choice(all_warehouse_ids)
        
    transport = random.choice(['Air', 'Sea', 'Land'])
    est_arrival = base_time + timedelta(days=random.randint(2, 10))
    
    legs_data.append((shipment_id, origin, destination, transport, est_arrival))
    
    num_updates = random.randint(1, 3)
    log_time = base_time
    
    for i in range(num_updates):
        status = random.choice(['In Transit', 'Delayed', 'Delivered']) if i == num_updates-1 else 'In Transit'
        log_time += timedelta(hours=random.randint(6, 24))
        
        location = f"In transit via {transport} near terminal checkpoint {random.randint(101, 999)}"
        if status == 'Delivered':
            location = "Final destination receiving dock"
            
        logs_data.append((shipment_id, status, log_time, location))

cursor.executemany("""
    INSERT INTO transit_legs (shipment_id, origin_warehouse_id, destination_warehouse_id, transport_type, estimated_arrival)
    VALUES (?, ?, ?, ?, ?);
""", legs_data)

cursor.executemany("""
    INSERT INTO status_logs (shipment_id, status, updated_at, current_location)
    VALUES (?, ?, ?, ?);
""", logs_data)

conn.commit()
conn.close()

print("✨ Successfully injected thousands of realistic rows into logistics.db!")
