------- Below Creating Database table 
CREATE TABLE IF NOT EXISTS Users (
  id bigserial PRIMARY KEY,
  user_name varchar(75),
  user_email varchar(150) UNIQUE NOT NULL,
  user_number varchar(25) UNIQUE NOT NULL,
  user_password varchar(155) NOT NULL,
  user_role varchar(25) CHECK (user_role IN ('Admin', 'Customer')) NOT NULL DEFAULT 'Customer',
  user_creation_date date DEFAULT now()
);


CREATE TABLE IF NOT EXISTS Vehicles (
  id bigserial PRIMARY KEY,
  vehicle_name varchar(50),
  vehicle_type varchar(25) CHECK (vehicle_type IN ('car', 'bike', 'truck')) NOT NULL,
  vehicle_model varchar(25),
  vehicle_reg_number varchar(50) UNIQUE NOT NULL,
  vehicle_rent decimal,
  vehicle_status varchar(25) CHECK (
    vehicle_status IN ('available', 'rented', 'maintenance')
  ) DEFAULT 'available',
  vehicle_reg_date date DEFAULT now()
);


CREATE TABLE IF NOT EXISTS Bookings (
  id bigserial PRIMARY KEY,
  booking_user_id bigint REFERENCES Users (id) NOT NULL,
  booking_vehicle_id bigint REFERENCES Vehicles (id) NOT NULL,
  booking_status varchar(25) CHECK (
    booking_status IN ('pending', 'confirmed', 'completed', 'cancelled')
  ) DEFAULT 'pending',
  booking_start date NOT NULL DEFAULT now(),
  booking_end date NOT NULL DEFAULT now(),
  booking_total_cost decimal
);


----- Now actually inserting data in a table
----- Insert Sample Users
INSERT INTO
  Users (
    user_name,
    user_email,
    user_number,
    user_password,
    user_role
  )
VALUES
  (
    'Alice',
    'alice@example.com',
    '1234567890',
    'pass123',
    'Customer'
  ),
  (
    'Bob',
    'bob@example.com',
    '0987654321',
    'pass456',
    'Admin'
  ),
  (
    'Charlie',
    'charlie@example.com',
    '1122334455',
    'pass789',
    'Customer'
  );


----- Insert Sample Vehicles
INSERT INTO
  Vehicles (
    vehicle_name,
    vehicle_type,
    vehicle_model,
    vehicle_reg_number,
    vehicle_rent,
    vehicle_status
  )
VALUES
  (
    'Toyota Corolla',
    'car',
    '2022',
    'ABC-123',
    50,
    'available'
  ),
  (
    'Honda Civic',
    'car',
    '2021',
    'DEF-456',
    60,
    'rented'
  ),
  (
    'Yamaha R15',
    'bike',
    '2023',
    'GHI-789',
    30,
    'available'
  ),
  (
    'Ford F-150',
    'truck',
    '2020',
    'JKL-012',
    100,
    'maintenance'
  );


----- Insert Sample Bookings
INSERT INTO
  Bookings (
    booking_user_id,
    booking_vehicle_id,
    booking_start,
    booking_end,
    booking_status,
    booking_total_cost
  )
VALUES
  (
    1,
    2,
    '2023-10-01',
    '2023-10-05',
    'completed',
    240
  ),
  (
    1,
    2,
    '2023-11-01',
    '2023-11-03',
    'completed',
    120
  ),
  (3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
  (1, 1, '2023-12-10', '2023-12-12', 'pending', 100);


----- Some Operations here
--- Query 1: JOIN
SELECT
  b.id AS booking_id,
  u.user_name AS customer_name,
  v.vehicle_name,
  b.booking_start,
  b.booking_end,
  b.booking_status
FROM
  Bookings AS b
  JOIN Users AS u ON b.booking_user_id = u.id
  JOIN Vehicles AS v ON b.booking_vehicle_id = v.id;


--- Query 2: EXISTS
SELECT
  *
FROM
  Vehicles v
WHERE
  NOT EXISTS (
    SELECT
      *
    FROM
      Bookings b
    WHERE
      b.booking_vehicle_id = v.id
  );


--- Query 3: WHERE
SELECT
  *
FROM
  Vehicles
WHERE
  vehicle_status = 'available'
  AND vehicle_type = 'car';


--- Query 4: (GROUP BY and HAVING)
SELECT
  v.vehicle_name,
  COUNT(b.id) AS total_bookings
FROM
  Vehicles v
  JOIN Bookings b ON v.id = b.booking_vehicle_id
GROUP BY
  v.vehicle_name
HAVING
  COUNT(b.id) > 2;


----- END END END END END
