-- Finding the description of the crime by the location
-- SELECT * FROM crime_scene_reports WHERE location = 'Al-Muizz Street';
-- Fetched the discription of the crime

-- Trying to get info(phone number) from the sobia king
-- SELECT * FROM sobia_king_sales WHERE order_details LIKE '2 Sobia, 1 Kharoub%';
-- Now we've got the phone number of the theft

-- Getting info by the phone number
-- SELECT * FROM phone_calls WHERE caller_number = '010-9999-8888' OR receiver_number = '010-9999-8888';
-- Now we've got the number of the driver who picked him up

-- SELECT * FROM phone_calls WHERE caller_number = '010-7777-6666' OR receiver_number = '010-7777-6666';

-- Fetching data from car owner
-- SELECT * FROM vehicle_owners WHERE phone_number = '011-7777-6666';
-- We've got now all the info of the car and the owner

-- Ensuring that this is the right car from the discription
-- SELECT * FROM traffic_cameras WHERE license_plate = '� � � - 1234';
-- Looks like there were multiple ways to get them

--Now it's time to reveal which train seat no. they are taking
SELECT seat_number FROM ramses_station_tickets WHERE national_id = 29011122233344;
-- It is 14B!
