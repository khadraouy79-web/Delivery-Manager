USE delivery_service;

-- Insert couriers
INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Youssef Karim', '0600000002', 'car', 'Long distance delivery'),
('Omar Hassan', '0600000003', 'motorcycle', 'City delivery'),
('Hamza Amine', '0600000004', 'car', 'Large orders'),
('Mehdi Said', '0600000005', 'motorcycle', 'Express delivery'),
('Anas Khalid', '0607054006', 'car', NULL),
('Ahmed Ali', '0654349794', 'motorcycle', 'Local delivery');

-- Insert deliveries
INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'Laptop', 4500.00, 'delivered', '2026-10-05', 1),
('ORD-002', 'Smartphone', 2500.00, 'delivered', '2026-10-10', 2),
('ORD-003', 'Shoes', 350.00, 'pending', '2026-12-20', 3),
('ORD-004', 'Keyboard', 250.00, 'delivered', '2026-11-15', 4),
('ORD-005', 'Gaming mouse', 600.00, 'delivered', '2026-11-20', 5),
('ORD-006', 'Monitor', 1800.00, 'pending', '2026-12-22', 1),
('ORD-007', 'Headphones', 450.00, 'delivered', '2026-09-12', 2),
('ORD-008', 'Office chair', 1200.00, 'delivered', '2026-09-18', 3),
('ORD-009', 'Books', 150.00, 'delivered', '2026-10-25', 4),
('ORD-010', 'Tablet', 3200.00, 'pending', '2026-12-25', 5),
('ORD-011', 'Smartwatch', 850.00, 'delivered', '2026-08-02', 1),
('ORD-012', 'Winter jacket', 550.00, 'delivered', '2026-08-08', 2),
('ORD-013', 'Coffee machine', 950.00, 'delivered', '2026-08-15', 3),
('ORD-014', 'USB cable', 45.00, 'delivered', '2026-08-20', 4),
('ORD-015', 'Gaming laptop', 12500.00, 'delivered', '2026-08-25', 5),
('ORD-016', 'Backpack', 280.00, 'delivered', '2026-09-03', 1),
('ORD-017', 'Printer', 1600.00, 'delivered', '2026-09-08', 2),
('ORD-018', 'Perfume', 420.00, 'delivered', '2026-09-12', 3),
('ORD-019', 'Wireless speaker', 750.00, 'delivered', '2026-09-18', 4),
('ORD-020', 'Television', 5800.00, 'delivered', '2026-09-25', 5),
('ORD-021', 'Power bank', 220.00, 'delivered', '2026-10-02', 1),
('ORD-022', 'Gaming console', 4900.00, 'delivered', '2026-10-08', 2),
('ORD-023', 'Sports equipment', 680.00, 'delivered', '2026-10-15', 3),
('ORD-024', 'Phone charger', 120.00, 'delivered', '2026-10-20', 4),
('ORD-025', 'Digital camera', 3700.00, 'delivered', '2026-10-25', 5),
('ORD-026', 'Desk lamp', 190.00, 'delivered', '2026-11-03', 1),
('ORD-027', 'Refrigerator', 4200.00, 'delivered', '2026-11-08', 2),
('ORD-028', 'Electric scooter', 3500.00, 'delivered', '2026-11-12', 3),
('ORD-029', 'School supplies', 175.00, 'delivered', '2026-11-18', 4),
('ORD-030', 'Computer case', 850.00, 'delivered', '2026-11-25', 5),
('ORD-031', 'Graphics card', 4200.00, 'pending', '2026-12-18', 1),
('ORD-032', 'Microphone', 650.00, 'pending', '2026-12-19', 2),
('ORD-033', 'Gaming chair', 1900.00, 'pending', '2026-12-20', 3),
('ORD-034', 'Mechanical keyboard', 780.00, 'pending', '2026-12-22', 4),
('ORD-035', 'External SSD', 950.00, 'pending', '2026-12-25', 5);