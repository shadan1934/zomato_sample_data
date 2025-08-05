
-- USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (name, email, phone, address) VALUES
('Alice Johnson', 'alice@example.com', '9876543210', '123 Park Street, Delhi'),
('Bob Smith', 'bob@example.com', '9765432109', '456 MG Road, Mumbai'),
('Charlie Gupta', 'charlie@example.com', '9654321098', '789 Brigade Road, Bangalore');

-- RESTAURANTS TABLE
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(255),
    cuisine VARCHAR(100),
    rating DECIMAL(2,1),
    open_time TIME,
    close_time TIME
);

INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES
('Spice Garden', 'Delhi', 'North Indian', 4.3, '10:00:00', '23:00:00'),
('Tandoori Treats', 'Mumbai', 'Mughlai', 4.0, '11:00:00', '22:30:00'),
('Curry House', 'Bangalore', 'South Indian', 4.5, '09:00:00', '21:30:00');

-- MENU TABLE
CREATE TABLE menu (
    item_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100),
    price DECIMAL(6,2),
    is_veg BOOLEAN,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES
(1, 'Paneer Butter Masala', 220.00, TRUE),
(1, 'Butter Chicken', 250.00, FALSE),
(2, 'Tandoori Chicken', 270.00, FALSE),
(2, 'Veg Biryani', 200.00, TRUE),
(3, 'Masala Dosa', 120.00, TRUE),
(3, 'Chicken Chettinad', 240.00, FALSE);

-- ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    total_amount DECIMAL(8,2),
    order_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES
(1, 1, 470.00, 'Delivered'),
(2, 2, 470.00, 'Preparing'),
(3, 3, 360.00, 'Delivered');

-- ORDER_ITEMS TABLE
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu(item_id)
);

INSERT INTO order_items (order_id, item_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(2, 4, 1),
(3, 5, 2),
(3, 6, 1);

-- REVIEWS TABLE
CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES
(1, 1, 5, 'Amazing food and quick service!'),
(2, 2, 4, 'Great taste but a bit spicy.'),
(3, 3, 5, 'Authentic flavors, must try!');

-- DELIVERY AGENTS TABLE
CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    current_status VARCHAR(20)
);

INSERT INTO delivery_agents (name, phone, current_status) VALUES
('Ravi Kumar', '9123456780', 'Available'),
('Sunil Mehra', '9234567810', 'On Delivery'),
('Anjali Sharma', '9345678120', 'Available');

-- DELIVERY DETAILS TABLE
CREATE TABLE delivery_details (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    agent_id INT,
    delivery_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES
(1, 2, '2025-07-20 18:30:00'),
(3, 1, '2025-07-21 13:00:00');

-- ADDITIONAL SAMPLE DATA
INSERT INTO users (name, email, phone, address) VALUES ('User4', 'user4@example.com', '9423456789', 'Address 4, City');
INSERT INTO users (name, email, phone, address) VALUES ('User5', 'user5@example.com', '9523456789', 'Address 5, City');
INSERT INTO users (name, email, phone, address) VALUES ('User6', 'user6@example.com', '9623456789', 'Address 6, City');
INSERT INTO users (name, email, phone, address) VALUES ('User7', 'user7@example.com', '9723456789', 'Address 7, City');
INSERT INTO users (name, email, phone, address) VALUES ('User8', 'user8@example.com', '9823456789', 'Address 8, City');
INSERT INTO users (name, email, phone, address) VALUES ('User9', 'user9@example.com', '9923456789', 'Address 9, City');
INSERT INTO users (name, email, phone, address) VALUES ('User10', 'user10@example.com', '91023456789', 'Address 10, City');
INSERT INTO users (name, email, phone, address) VALUES ('User11', 'user11@example.com', '91123456789', 'Address 11, City');
INSERT INTO users (name, email, phone, address) VALUES ('User12', 'user12@example.com', '91223456789', 'Address 12, City');
INSERT INTO users (name, email, phone, address) VALUES ('User13', 'user13@example.com', '91323456789', 'Address 13, City');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant4', 'City4', 'Italian', 3.1, '21:57:00', '17:37:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant5', 'City5', 'Chinese', 4.9, '12:08:00', '20:45:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant6', 'City6', 'Mexican', 3.0, '09:55:00', '13:34:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant7', 'City7', 'Thai', 3.4, '09:16:00', '16:01:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant8', 'City8', 'Japanese', 4.2, '09:51:00', '18:33:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant9', 'City9', 'Continental', 3.4, '15:59:00', '13:54:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant10', 'City10', 'Punjabi', 3.7, '19:05:00', '14:58:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant11', 'City11', 'Gujarati', 3.1, '12:53:00', '20:52:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant12', 'City12', 'Korean', 4.4, '11:15:00', '20:53:00');
INSERT INTO restaurants (name, location, cuisine, rating, open_time, close_time) VALUES ('Restaurant13', 'City13', 'Fast Food', 3.8, '22:25:00', '19:24:00');
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (4, 'Item4_0', 129.26, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (4, 'Item4_1', 133.69, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (5, 'Item5_0', 287.17, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (5, 'Item5_1', 383.11, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (6, 'Item6_0', 332.37, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (6, 'Item6_1', 493.37, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (7, 'Item7_0', 371.96, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (7, 'Item7_1', 359.35, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (8, 'Item8_0', 206.37, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (8, 'Item8_1', 405.98, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (9, 'Item9_0', 159.63, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (9, 'Item9_1', 210.73, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (10, 'Item10_0', 368.97, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (10, 'Item10_1', 143.83, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (11, 'Item11_0', 328.0, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (11, 'Item11_1', 418.02, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (12, 'Item12_0', 484.22, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (12, 'Item12_1', 283.91, FALSE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (13, 'Item13_0', 293.89, TRUE);
INSERT INTO menu (restaurant_id, item_name, price, is_veg) VALUES (13, 'Item13_1', 405.81, FALSE);
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (7, 8, 655.44, 'Cancelled');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (2, 6, 586.6, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (8, 4, 654.3, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (5, 13, 273.58, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (4, 2, 456.7, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (12, 2, 485.4, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (1, 3, 454.35, 'Preparing');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (11, 4, 358.39, 'Delivered');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (13, 5, 570.34, 'Cancelled');
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (5, 5, 554.82, 'Preparing');
INSERT INTO order_items (order_id, item_id, quantity) VALUES (4, 33, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (4, 12, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (4, 12, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (5, 5, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (5, 13, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (6, 15, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (6, 3, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (6, 11, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (7, 21, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (7, 9, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (8, 14, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (9, 31, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (9, 4, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (10, 20, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (10, 13, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (10, 28, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (11, 19, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (12, 32, 3);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (12, 18, 2);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (12, 10, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (13, 17, 1);
INSERT INTO order_items (order_id, item_id, quantity) VALUES (13, 15, 2);
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (9, 8, 2, 'Sample review 4');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (11, 11, 2, 'Sample review 5');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (3, 10, 1, 'Sample review 6');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (6, 9, 3, 'Sample review 7');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (2, 2, 2, 'Sample review 8');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (7, 5, 1, 'Sample review 9');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (4, 10, 1, 'Sample review 10');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (12, 5, 4, 'Sample review 11');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (10, 5, 5, 'Sample review 12');
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES (12, 5, 2, 'Sample review 13');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent4', '9844567890', 'On Delivery');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent5', '9854567890', 'Off Duty');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent6', '9864567890', 'Off Duty');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent7', '9874567890', 'Off Duty');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent8', '9884567890', 'Available');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent9', '9894567890', 'Available');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent10', '98104567890', 'On Delivery');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent11', '98114567890', 'Off Duty');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent12', '98124567890', 'On Delivery');
INSERT INTO delivery_agents (name, phone, current_status) VALUES ('Agent13', '98134567890', 'Off Duty');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (4, 11, '2025-07-08 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (5, 11, '2025-07-10 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (6, 5, '2025-07-17 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (7, 3, '2025-06-29 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (8, 2, '2025-06-22 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (9, 6, '2025-06-30 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (10, 8, '2025-07-10 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (11, 6, '2025-06-28 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (12, 2, '2025-06-28 12:32:55');
INSERT INTO delivery_details (order_id, agent_id, delivery_time) VALUES (13, 4, '2025-07-02 12:32:55');

-- DELIVERY STATUS TABLE

-- DELIVERY STATUS TABLE
CREATE TABLE delivery_status (
    status_id INT PRIMARY KEY,
    delivery_id INT,
    status VARCHAR(50),
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (delivery_id) REFERENCES delivery_details(delivery_id)
);

-- Sample statuses for existing deliveries (IDs 1–13)
INSERT INTO delivery_status (delivery_id, status, updated_at) VALUES
(1, 'Order Placed', '2025-07-20 18:00:00'),
(1, 'Preparing', '2025-07-20 18:10:00'),
(1, 'Out for Delivery', '2025-07-20 18:25:00'),
(1, 'Delivered', '2025-07-20 18:30:00'),

(2, 'Order Placed', '2025-07-21 12:00:00'),
(2, 'Preparing', '2025-07-21 12:10:00'),
(2, 'Out for Delivery', '2025-07-21 12:50:00'),
(2, 'Delivered', '2025-07-21 13:00:00');


-- COMPLAINTS TABLE
CREATE TABLE complaints (
    complaint_id INT PRIMARY KEY,
    user_id INT,
    order_id INT,
    complaint_text TEXT,
    complaint_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Sample complaints
INSERT INTO complaints (user_id, order_id, complaint_text, status) VALUES
(1, 1, 'Food was cold on arrival.', 'Resolved'),
(2, 2, 'Received wrong item in the order.', 'Pending'),
(3, 3, 'Delivery was delayed by 30 minutes.', 'In Progress'),
(4, 4, 'Item was missing from the package.', 'Resolved'),
(5, 5, 'Poor packaging and leaked gravy.', 'Pending');


 -- Orders
INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES
(4, 5, 320.00, 'Delivered'),
(5, 2, 450.50, 'Preparing'),
(6, 3, 610.75, 'Cancelled'),
(7, 7, 295.00, 'Delivered'),
(8, 8, 330.00, 'Delivered'),
(9, 10, 510.25, 'Preparing'),
(10, 11, 400.00, 'Delivered'),
(11, 12, 475.00, 'Cancelled'),
(12, 1, 620.00, 'Preparing'),
(13, 6, 285.25, 'Delivered');


 -- Complaints
INSERT INTO complaints (user_id, order_id, complaint_text, status) VALUES
(4, 14, 'Packaging was poor and item spilled.', 'Pending'),
(5, 15, 'Food arrived very late.', 'In Progress'),
(6, 16, 'Wrong item delivered.', 'Resolved'),
(7, 17, 'Quantity was less than mentioned.', 'Pending'),
(8, 18, 'Cold food delivered.', 'Resolved'),
(9, 19, 'Item missing from order.', 'Pending'),
(10, 20, 'Delivery agent was rude.', 'In Progress'),
(11, 21, 'Unhygienic packaging.', 'Pending'),
(12, 22, 'Order was cancelled without notice.', 'Resolved'),
(13, 23, 'Too spicy despite mild request.', 'Pending');


-- For delivery_id 4 to 13 (linked to order_id 14 to 23)
INSERT INTO delivery_status (delivery_id, status, updated_at) VALUES
(4, 'Order Placed', '2025-07-20 17:10:00'),
(4, 'Preparing', '2025-07-20 17:20:00'),
(4, 'Out for Delivery', '2025-07-20 17:40:00'),
(4, 'Delivered', '2025-07-20 18:00:00'),

(5, 'Order Placed', '2025-07-20 16:15:00'),
(5, 'Preparing', '2025-07-20 16:30:00'),
(5, 'Out for Delivery', '2025-07-20 16:50:00'),
(5, 'Delivered', '2025-07-20 17:10:00'),

(6, 'Order Placed', '2025-07-20 18:30:00'),
(6, 'Preparing', '2025-07-20 18:45:00'),
(6, 'Out for Delivery', '2025-07-20 19:00:00'),
(6, 'Delivered', '2025-07-20 19:20:00'),

(7, 'Order Placed', '2025-07-20 19:05:00'),
(7, 'Preparing', '2025-07-20 19:20:00'),
(7, 'Out for Delivery', '2025-07-20 19:40:00'),
(7, 'Delivered', '2025-07-20 20:00:00'),

(8, 'Order Placed', '2025-07-20 20:10:00'),
(8, 'Preparing', '2025-07-20 20:25:00'),
(8, 'Out for Delivery', '2025-07-20 20:45:00'),
(8, 'Delivered', '2025-07-20 21:00:00'),

(9, 'Order Placed', '2025-07-20 21:00:00'),
(9, 'Preparing', '2025-07-20 21:15:00'),
(9, 'Out for Delivery', '2025-07-20 21:30:00'),
(9, 'Delivered', '2025-07-20 21:50:00'),

(10, 'Order Placed', '2025-07-20 22:00:00'),
(10, 'Preparing', '2025-07-20 22:15:00'),
(10, 'Out for Delivery', '2025-07-20 22:30:00'),
(10, 'Delivered', '2025-07-20 22:45:00'),

(11, 'Order Placed', '2025-07-21 09:00:00'),
(11, 'Preparing', '2025-07-21 09:15:00'),
(11, 'Out for Delivery', '2025-07-21 09:35:00'),
(11, 'Delivered', '2025-07-21 09:50:00'),

(12, 'Order Placed', '2025-07-21 10:05:00'),
(12, 'Preparing', '2025-07-21 10:20:00'),
(12, 'Out for Delivery', '2025-07-21 10:40:00'),
(12, 'Delivered', '2025-07-21 10:55:00'),

(13, 'Order Placed', '2025-07-21 11:10:00'),
(13, 'Preparing', '2025-07-21 11:25:00'),
(13, 'Out for Delivery', '2025-07-21 11:40:00'),
(13, 'Delivered', '2025-07-21 11:55:00');


SELECT * FROM users;
SELECT * FROM restaurants;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM menu;
SELECT * FROM delivery_status;
SELECT * FROM delivery_agents;
SELECT * FROM delivery_details;
SELECT * FROM reviews;
SELECT * FROM complaints;