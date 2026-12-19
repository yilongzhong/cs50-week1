-- Find the crime scene report on Humphrey Street on July 28, 2025
SELECT description FROM crime_scene_reports
WHERE year = 2025 AND month = 7 AND day = 28 AND street = 'Humphrey Street';

-- Find interviews from July 28, 2025 that mention the bakery
SELECT name, transcript FROM interviews
WHERE year = 2025 AND month = 7 AND day = 28 AND transcript LIKE '%bakery%';

-- Check bakery security logs around 10:15-10:25 AM
SELECT license_plate FROM bakery_security_logs
WHERE year = 2025 AND month = 7 AND day = 28
AND hour = 10 AND minute >= 15 AND minute <= 25;

-- Find ATM withdrawals at Leggett Street
SELECT account_number FROM atm_transactions
WHERE year = 2025 AND month = 7 AND day = 28
AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw';

-- Find phone calls under 60 seconds on July 28
SELECT caller, receiver FROM phone_calls
WHERE year = 2025 AND month = 7 AND day = 28 AND duration < 60;

-- Find the earliest flight out of Fiftyville on July 29
SELECT flights.id, airports.city, flights.hour, flights.minute
FROM flights JOIN airports ON flights.destination_airport_id = airports.id
WHERE flights.year = 2025 AND flights.month = 7 AND flights.day = 29
ORDER BY flights.hour, flights.minute LIMIT 1;

-- Identify passengers on that earliest flight
SELECT people.name FROM people
JOIN passengers ON people.passport_number = passengers.passport_number
WHERE passengers.flight_id = 36;

-- Find the accomplice by matching phone call receiver
SELECT name FROM people
WHERE phone_number IN (
    SELECT receiver FROM phone_calls
    WHERE year = 2025 AND month = 7 AND day = 28
    AND duration < 60
    AND caller = (
        SELECT phone_number FROM people WHERE name = 'Bruce'
    )
);
