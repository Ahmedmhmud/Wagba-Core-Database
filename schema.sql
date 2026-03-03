CREATE TABLE `Customer` (
  `id` <type>,
  `name` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Cust_phone_num` (
  `cust_id` <type>,
  `phone_number` <type>,
  PRIMARY KEY (`cust_id`, `phone_number`),
  FOREIGN KEY (`cust_id`)
      REFERENCES `Customer`(`id`)
);

CREATE TABLE `Cust_address` (
  `GPS_coordinates` <type>,
  `label (work,home)` <type>,
  `street` <type>,
  `building` <type>,
  `floor` <type>,
  `cust_id` <type>,
  PRIMARY KEY (`GPS_coordinates`, `cust_id`)
);

CREATE TABLE `Wallet Ledger` (
  `id` <type>,
  `cust_id` <type>,
  `balance` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Delivery_cap` (
  `id` <type>,
  `vehicle_details` <type>,
  `current_status` <type>,
  `Base_pay` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Delivery_bonus` (
  `bonus` <type>,
  `timestamp` <type>,
  `cap_id` <type>,
  PRIMARY KEY (`timestamp`, `cap_id`),
  FOREIGN KEY (`timestamp`)
      REFERENCES `Delivery_cap`(`vehicle_details`)
);

CREATE TABLE `Restaurant` (
  `id` <type>,
  `name` <type>,
  `image` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Branch` (
  `id` <type>,
  `Location` <type>,
  `restaurant_id` <type>,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`id`)
      REFERENCES `Restaurant`(`id`)
);

CREATE TABLE `Delivery_zone` (
  `location` <type>,
  `branch_id` <type>,
  FOREIGN KEY (`location`)
      REFERENCES `Branch`(`id`)
);

CREATE TABLE `Operating_hours` (
  `from` <type>,
  `to` <type>,
  `branch_id` <type>,
  PRIMARY KEY (`from`, `to`)
);

CREATE TABLE `Menu` (
  `id` <type>,
  `name` <type>,
  `branch_id` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Category` (
  `id` <type>,
  `name` <type>,
  `menu_id` <type>,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`id`)
      REFERENCES `Menu`(`id`)
);

CREATE TABLE `Item` (
  `id` <type>,
  `name` <type>,
  `is_available` <type>,
  `price` <type>,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`id`)
      REFERENCES `Category`(`id`)
);

CREATE TABLE `Modifiers` (
  `id` <type>,
  `name` <type>,
  `over_price` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Item_rating` (
  `rating` <type>,
  `item_id` <type>,
  `order_id` <type>
);

CREATE TABLE `Promocode` (
  `id` <type>,
  `code` <type>,
  `is_expired` <type>,
  `expiration_date` <type>,
  `total_global_usage` <type>,
  `discount` <type>,
  PRIMARY KEY (`id`)
);

CREATE TABLE `Order_item` (
  `order_id` <type>,
  `item_id` <type>,
  `quantity` <type>,
  `final_price` <type>,
  `modifier_id` <type>,
  PRIMARY KEY (`order_id`, `item_id`),
  FOREIGN KEY (`order_id`)
      REFERENCES `Modifiers`(`over_price`)
);

CREATE TABLE `Payment` (
  `payment_id` <type>,
  `wallet_id` <type>,
  `credit` <type>,
  `debit` <type>,
  `Payment_type` <type>,
  `timestamp` <type>,
  `order_id` <type>,
  PRIMARY KEY (`payment_id`)
);

CREATE TABLE `Order` (
  `id` <type>,
  `is_Donation` <type>,
  `delivery_factor` <type>,
  `current_status` <type>,
  `address` <type>,
  `timestamp` <type>,
  `total_price` <type>,
  `delivery_fee` <type>,
  `promocode_id` <type>,
  `Cap_id` <type>,
  `branch_id` <type>,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`current_status`)
      REFERENCES `Item_rating`(`rating`),
  FOREIGN KEY (`branch_id`)
      REFERENCES `Promocode`(`expiration_date`),
  FOREIGN KEY (`Cap_id`)
      REFERENCES `Order_item`(`item_id`),
  FOREIGN KEY (`branch_id`)
      REFERENCES `Delivery_cap`(`vehicle_details`),
  FOREIGN KEY (`Cap_id`)
      REFERENCES `Customer`(`name`),
  FOREIGN KEY (`delivery_fee`)
      REFERENCES `Payment`(`order_id`)
);

CREATE TABLE `General_rating` (
  `restaurant_rating` <type>,
  `captain_rating` <type>,
  `order_id` <type>
);

CREATE TABLE `Item_modifier` (
  `item_id` <type>,
  `modifier_id` <type>,
  PRIMARY KEY (`item_id`, `modifier_id`),
  FOREIGN KEY (`item_id`)
      REFERENCES `Item`(`id`)
);

CREATE TABLE `cust_promo_limit` (
  `cust_id` <type>,
  `promo_id` <type>,
  `usage_per_user` <type>,
  PRIMARY KEY (`cust_id`, `promo_id`),
  FOREIGN KEY (`promo_id`)
      REFERENCES `Promocode`(`is_expired`)
);