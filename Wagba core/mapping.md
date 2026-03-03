# Wagba Core Database - Schema Mapping

## Entities

### Customer
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |

### Wallet_Ledger
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| cust_id | INT | FK → Customer(id) |
| balance | DECIMAL(10,2) | DEFAULT 0 |

### Payment
| Column | Type | Constraints |
|--------|------|-------------|
| payment_id | INT | PK, AUTO_INCREMENT |
| wallet_id | INT | FK → Wallet_Ledger(id) |
| credit | DECIMAL(10,2) | DEFAULT 0 |
| debit | DECIMAL(10,2) | DEFAULT 0 |
| payment_type | VARCHAR(50) | |
| timestamp | DATETIME | DEFAULT CURRENT_TIMESTAMP |
| order_id | INT | |

### Restaurant
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL |
| image | VARCHAR(255) | |

### Branch
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| location | VARCHAR(255) | |
| restaurant_id | INT | FK → Restaurant(id) |

### Menu
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | |
| branch_id | INT | FK → Branch(id) |

### Category
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | |
| menu_id | INT | FK → Menu(id) |

### Item
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | |
| is_available | BOOLEAN | DEFAULT TRUE |
| price | DECIMAL(10,2) | |
| category_id | INT | FK → Category(id) |

### Modifiers
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | |
| over_price | DECIMAL(10,2) | |

### Orders
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| cust_id | INT | FK → Customer(id) |
| is_donation | BOOLEAN | DEFAULT FALSE |
| delivery_factor | DECIMAL(5,2) | |
| current_status | VARCHAR(50) | |
| address | VARCHAR(255) | |
| timestamp | DATETIME | DEFAULT CURRENT_TIMESTAMP |
| total_price | DECIMAL(10,2) | |
| delivery_fee | DECIMAL(10,2) | |
| promocode_id | INT | |
| cap_id | INT | |
| branch_id | INT | FK → Branch(id) |

### Promocode
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| code | VARCHAR(50) | |
| is_expired | BOOLEAN | DEFAULT FALSE |
| expiration_date | DATE | |
| total_global_usage | INT | DEFAULT 0 |
| discount | DECIMAL(5,2) | |

### Delivery_Cap
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| vehicle_details | VARCHAR(255) | |
| current_status | VARCHAR(50) | |
| base_pay | DECIMAL(10,2) | |

### Delivery_Bonus
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| bonus | DECIMAL(10,2) | |
| timestamp | DATETIME | DEFAULT CURRENT_TIMESTAMP |
| cap_id | INT | FK → Delivery_Cap(id) |

### Cust_Address
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| gps_coordinates | VARCHAR(100) | |
| label | VARCHAR(100) | |
| street | VARCHAR(100) | |
| building | VARCHAR(50) | |
| floor | VARCHAR(50) | |
| cust_id | INT | FK → Customer(id) |

### Operating_Hours
| Column | Type | Constraints |
|--------|------|-------------|
| id | INT | PK, AUTO_INCREMENT |
| open_time | TIME | |
| close_time | TIME | |
| branch_id | INT | FK → Branch(id) |

---

## Junction / Relationship Tables

### Item_Modifier
| Column | Type | Constraints |
|--------|------|-------------|
| item_id | INT | PK, FK → Item(id) |
| modifier_id | INT | PK, FK → Modifiers(id) |

### Order_Item
| Column | Type | Constraints |
|--------|------|-------------|
| order_id | INT | PK, FK → Orders(id) |
| item_id | INT | PK, FK → Item(id) |
| quantity | INT | |
| final_price | DECIMAL(10,2) | |
| modifier_id | INT | FK → Modifiers(id) |

### Cust_Promo_Limit
| Column | Type | Constraints |
|--------|------|-------------|
| cust_id | INT | PK, FK → Customer(id) |
| promo_id | INT | PK, FK → Promocode(id) |
| usage_per_user | INT | DEFAULT 0 |

### Cust_Phone_Num
| Column | Type | Constraints |
|--------|------|-------------|
| cust_id | INT | PK, FK → Customer(id) |
| phone_number | VARCHAR(20) | PK |

### Delivery_Zone
| Column | Type | Constraints |
|--------|------|-------------|
| location | VARCHAR(255) | PK |
| branch_id | INT | PK, FK → Branch(id) |

### Item_Rating
| Column | Type | Constraints |
|--------|------|-------------|
| rating | INT | CHECK (1–5) |
| item_id | INT | FK → Item(id) |
| order_id | INT | FK → Orders(id) |

### General_Rating
| Column | Type | Constraints |
|--------|------|-------------|
| restaurant_rating | INT | CHECK (1–5) |
| captain_rating | INT | CHECK (1–5) |
| order_id | INT | FK → Orders(id) |

---

## Relationships Summary

- Customer 1 → N Wallet_Ledger
- Customer 1 → N Orders
- Customer 1 → N Cust_Phone_Num
- Customer 1 → N Cust_Address
- Customer M → N Promocode (via Cust_Promo_Limit)
- Wallet_Ledger 1 → N Payment
- Restaurant 1 → N Branch
- Branch 1 → N Menu
- Branch 1 → N Delivery_Zone
- Branch 1 → N Operating_Hours
- Branch 1 → N Orders
- Menu 1 → N Category
- Category 1 → N Item
- Item M → N Modifiers (via Item_Modifier)
- Item 1 → N Item_Rating
- Orders 1 → N Order_Item
- Orders 1 → N Item_Rating
- Orders 1 → 1 General_Rating
- Delivery_Cap 1 → N Delivery_Bonus