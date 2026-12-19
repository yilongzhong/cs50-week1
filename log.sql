-- Query crime scene reports for July 28, 2025 on Humphrey Street
SELECT description FROM crime_scene_reports
WHERE year = 2025 AND month = 7 AND day = 28 AND street = 'Humphrey Street';

-- Find interviews mentioning the bakery
SELECT name, transcript FROM interviews
WHERE year = 2025 AND month = 7 AND day = 28 AND transcript LIKE '%bakery%';

-- Check bakery security logs around 10:15-10:25
SELECT license_plate FROM bakery_security_logs
WHERE year = 2025 AND month = 7 AND day = 28
AND hour = 10 AND minute >= 15 AND minute <= 25;

-- Check ATM withdrawals at Leggett Street
SELECT account_number FROM atm_transactions
WHERE year = 2025 AND month = 7 AND day = 28
AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw';

-- Check short phone calls (< 60 seconds)
SELECT caller, receiver FROM phone_calls
WHERE year = 2025 AND month = 7 AND day = 28 AND duration < 60;

-- Find earliest flight out of Fiftyville on July 29
SELECT flights.id, airports.city, flights.hour, flights.minute
FROM flights JOIN airports ON flights.destination_airport_id = airports.id
WHERE flights.year = 2025 AND flights.month = 7 AND flights.day = 29
ORDER BY flights.hour, flights.minute LIMIT 1;

-- Find passengers on that earliest flight
SELECT people.name FROM people
JOIN passengers ON people.passport_number = passengers.passport_number
WHERE passengers.flight_id = 36;
