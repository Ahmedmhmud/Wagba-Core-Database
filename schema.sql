CREATE DATABASE food_delivery;
USE food_delivery;

-- -------------------- Customer --------------------
CREATE TABLE Customer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- -------------------- Wallet --------------------
CREATE TABLE Wallet_Ledger (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cust_id INT NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (cust_id) REFERENCES Customer(id)
) ENGINE=InnoDB;

-- -------------------- Payment --------------------
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    wallet_id INT,
    credit DECIMAL(10,2) DEFAULT 0,
    debit DECIMAL(10,2) DEFAULT 0,
    payment_type VARCHAR(50),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_id INT,
    FOREIGN KEY (wallet_id) REFERENCES Wallet_Ledger(id)
) ENGINE=InnoDB;

-- -------------------- Restaurant --------------------
CREATE TABLE Restaurant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    image VARCHAR(255)
) ENGINE=InnoDB;

-- -------------------- Branch --------------------
CREATE TABLE Branch (
    id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(255),
    restaurant_id INT,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(id)
) ENGINE=InnoDB;

-- -------------------- Menu --------------------
CREATE TABLE Menu (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branch(id)
) ENGINE=InnoDB;

-- -------------------- Category --------------------
CREATE TABLE Category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    menu_id INT,
    FOREIGN KEY (menu_id) REFERENCES Menu(id)
) ENGINE=InnoDB;

-- -------------------- Item --------------------
CREATE TABLE Item (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE,
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(id)
) ENGINE=InnoDB;

-- -------------------- Modifiers --------------------
CREATE TABLE Modifiers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    over_price DECIMAL(10,2)
) ENGINE=InnoDB;

-- -------------------- Item Modifier --------------------
CREATE TABLE Item_Modifier (
    item_id INT,
    modifier_id INT,
    PRIMARY KEY (item_id, modifier_id),
    FOREIGN KEY (item_id) REFERENCES Item(id),
    FOREIGN KEY (modifier_id) REFERENCES Modifiers(id)
) ENGINE=InnoDB;

-- -------------------- Orders --------------------
CREATE TABLE Orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cust_id INT,
    is_donation BOOLEAN DEFAULT FALSE,
    delivery_factor DECIMAL(5,2),
    current_status VARCHAR(50),
    address VARCHAR(255),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_price DECIMAL(10,2),
    delivery_fee DECIMAL(10,2),
    promocode_id INT,
    cap_id INT,
    branch_id INT,
    FOREIGN KEY (cust_id) REFERENCES Customer(id),
    FOREIGN KEY (branch_id) REFERENCES Branch(id)
) ENGINE=InnoDB;

-- -------------------- Order Item --------------------
CREATE TABLE Order_Item (
    order_id INT,
    item_id INT,
    quantity INT,
    final_price DECIMAL(10,2),
    modifier_id INT,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES Orders(id),
    FOREIGN KEY (item_id) REFERENCES Item(id),
    FOREIGN KEY (modifier_id) REFERENCES Modifiers(id)
) ENGINE=InnoDB;

-- -------------------- Promocode --------------------
CREATE TABLE Promocode (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50),
    is_expired BOOLEAN DEFAULT FALSE,
    expiration_date DATE,
    total_global_usage INT DEFAULT 0,
    discount DECIMAL(5,2)
) ENGINE=InnoDB;

-- -------------------- Customer Promo Limit --------------------
CREATE TABLE Cust_Promo_Limit (
    cust_id INT,
    promo_id INT,
    usage_per_user INT DEFAULT 0,
    PRIMARY KEY (cust_id, promo_id),
    FOREIGN KEY (cust_id) REFERENCES Customer(id),
    FOREIGN KEY (promo_id) REFERENCES Promocode(id)
) ENGINE=InnoDB;

-- -------------------- Delivery Captain --------------------
CREATE TABLE Delivery_Cap (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_details VARCHAR(255),
    current_status VARCHAR(50),
    base_pay DECIMAL(10,2)
) ENGINE=InnoDB;

-- -------------------- Delivery Bonus --------------------
CREATE TABLE Delivery_Bonus (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bonus DECIMAL(10,2),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    cap_id INT,
    FOREIGN KEY (cap_id) REFERENCES Delivery_Cap(id)
) ENGINE=InnoDB;

-- -------------------- Ratings --------------------
CREATE TABLE Item_Rating (
    rating INT CHECK (rating BETWEEN 1 AND 5),
    item_id INT,
    order_id INT,
    FOREIGN KEY (item_id) REFERENCES Item(id),
    FOREIGN KEY (order_id) REFERENCES Orders(id)
) ENGINE=InnoDB;

CREATE TABLE General_Rating (
    restaurant_rating INT CHECK (restaurant_rating BETWEEN 1 AND 5),
    captain_rating INT CHECK (captain_rating BETWEEN 1 AND 5),
    order_id INT,
    FOREIGN KEY (order_id) REFERENCES Orders(id)
) ENGINE=InnoDB;

-- -------------------- Customer Phone --------------------
CREATE TABLE Cust_Phone_Num (
    cust_id INT,
    phone_number VARCHAR(20),
    PRIMARY KEY (cust_id, phone_number),
    FOREIGN KEY (cust_id) REFERENCES Customer(id)
) ENGINE=InnoDB;

-- -------------------- Customer Address --------------------
CREATE TABLE Cust_Address (
    id INT AUTO_INCREMENT PRIMARY KEY,
    gps_coordinates VARCHAR(100),
    label VARCHAR(100),
    street VARCHAR(100),
    building VARCHAR(50),
    floor VARCHAR(50),
    cust_id INT,
    FOREIGN KEY (cust_id) REFERENCES Customer(id)
) ENGINE=InnoDB;

-- -------------------- Delivery Zone --------------------
CREATE TABLE Delivery_Zone (
    location VARCHAR(255),
    branch_id INT,
    PRIMARY KEY (location, branch_id),
    FOREIGN KEY (branch_id) REFERENCES Branch(id)
) ENGINE=InnoDB;

-- -------------------- Operating Hours --------------------
CREATE TABLE Operating_Hours (
    id INT AUTO_INCREMENT PRIMARY KEY,
    open_time TIME,
    close_time TIME,
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branch(id)
) ENGINE=InnoDB;