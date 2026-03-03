USE food_delivery;

INSERT INTO Customer (name) VALUES 
('Ahmed Mahmoud'), ('Hamdi  Emad'), ('Mohamed Hagag'), ('Shams Ashraf'), ('jana ahmed'),
('Laila Ahmed'), ('Khaled Nour'), ('Hoda Mahmoud'), ('Youssef Idrees'), ('Nour El Din'),
('Zainab Fawzy'), ('Mostafa Gamal'), ('Dina Samir'), ('Tarek Yehia'), ('Mariam Soliman'),
('Hany Ramzy'), ('Fady Ibrahim'), ('Rania Youssef'), ('Amr Diab'), ('Salma Adel');

INSERT INTO Wallet_Ledger (cust_id, balance) 
SELECT id, ROUND(100 + (RAND() * 900), 2) FROM Customer;

INSERT INTO Restaurant (name, image) VALUES 
('Burger King', 'bk_logo.png'), 
('Pizza Hut', 'ph_logo.png'), 
('KFC', 'kfc_logo.png'), 
('Sushi House', 'sushi_logo.png'), 
('Pasta Palace', 'pasta_logo.png');

INSERT INTO Branch (location, restaurant_id) VALUES 
('Maadi, Cairo', 1), 
('Zamalek, Cairo', 2), 
('Nasr City, Cairo', 3), 
('Dokki, Giza', 4), 
('Sheikh Zayed, Giza', 5);

INSERT INTO Menu (name, branch_id) VALUES 
('BK Main Menu', 1), ('PH Main Menu', 2), ('KFC Main Menu', 3), ('Sushi Deluxe', 4), ('Pasta Classics', 5);

INSERT INTO Category (name, menu_id) VALUES 
('Beef Burgers', 1), ('Chicken Burgers', 1), ('Sides', 1), 
('Classic Pizza', 2), ('Stuffed Crust', 2), ('Appetizers', 2);

INSERT INTO Item (name, price, category_id) VALUES 
('Whopper', 150.00, 1), ('Double Cheeseburger', 120.00, 1), 
('Chicken Royale', 130.00, 2), ('Spicy Chicken', 135.00, 2), 
('French Fries', 40.00, 3), ('Onion Rings', 45.00, 3),      
('Margherita Pizza', 180.00, 4), ('Pepperoni', 210.00, 4), 
('Super Supreme', 250.00, 5), ('Meat Lovers', 260.00, 5),  
('Garlic Bread', 60.00, 6), ('Chicken Wings', 90.00, 6);   

INSERT INTO Modifiers (name, over_price) VALUES 
('Extra Cheese', 15.00), ('Add Jalapeno', 10.00), ('Large Size', 30.00), ('Extra Sauce', 5.00);

INSERT INTO Item_Modifier (item_id, modifier_id) VALUES 
(1, 1), (1, 2), (1, 3), (7, 1), (7, 3);         

INSERT INTO Delivery_Cap (vehicle_details, current_status, base_pay) VALUES 
('Honda Bike - ABC 123', 'Available', 50.00),
('Yamaha Bike - XYZ 789', 'Busy', 55.00),
('Suzuki Van - DEF 456', 'Available', 70.00),
('Bicycle - GHI 321', 'Available', 30.00),
('Honda Bike - JKL 654', 'Offline', 50.00),
('Yamaha Bike - MNO 987', 'Available', 55.00),
('Toyota Corolla - PQR 111', 'Busy', 100.00),
('Vespa - STU 222', 'Available', 45.00),
('Honda Bike - VWX 333', 'Available', 50.00),
('Bicycle - YZA 444', 'Available', 30.00);

INSERT INTO Promocode (code, discount, expiration_date) VALUES 
('WELCOME50', 50.00, '2026-12-31'),
('RAMADAN20', 20.00, '2026-04-30'),
('FREE_DEL', 15.00, '2026-01-01');

INSERT INTO Orders (cust_id, branch_id, is_donation, current_status, total_price, delivery_fee, timestamp, address) VALUES 
(1, 1, FALSE, 'Delivered', 200.00, 20.00, '2026-03-01 14:00:00', 'Maadi Road 9'),
(2, 2, FALSE, 'Delivered', 350.00, 25.00, '2026-03-01 18:15:00', 'Zamalek St.'),
(3, 1, TRUE, 'Delivered', 150.00, 0.00, '2026-03-02 12:00:00', 'Charity Org A'),
(4, 3, FALSE, 'Cancelled', 100.00, 15.00, '2026-03-02 15:00:00', 'Nasr City'),
(5, 4, FALSE, 'Delivered', 500.00, 30.00, '2026-03-02 20:00:00', 'Dokki Square');

INSERT INTO Orders (cust_id, branch_id, is_donation, current_status, total_price, delivery_fee, timestamp)
SELECT 
    (FLOOR(1 + RAND() * 20)), 
    (FLOOR(1 + RAND() * 5)), 
    (RAND() > 0.8), 
    'Delivered', 
    (ROUND(100 + RAND() * 400, 2)), 
    20.00,
    DATE_SUB(NOW(), INTERVAL (RAND() * 100) HOUR)
FROM Customer CROSS JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3) AS t LIMIT 45;

INSERT INTO Order_Item (order_id, item_id, quantity, final_price) VALUES 
(1, 1, 1, 150.00), (1, 5, 1, 40.00),
(2, 7, 2, 360.00),
(3, 1, 1, 150.00);

INSERT INTO Payment (wallet_id, debit, payment_type, order_id) VALUES 
(1, 220.00, 'Wallet', 1),
(2, 375.00, 'Wallet', 2),
(3, 150.00, 'Wallet', 3);

INSERT INTO General_Rating (restaurant_rating, captain_rating, order_id) VALUES 
(5, 4, 1), (4, 5, 2), (5, 5, 3);