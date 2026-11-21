CREATE DATABASE foodapp_db;

USE foodapp_db;

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    cuisine_type VARCHAR(50),
    rating DECIMAL(3,1)
);

INSERT INTO restaurants (name, city, cuisine_type, rating)
VALUES
('Honest', 'Ahmedabad', 'Fast Food', 4.2),
('Dominos', 'Surat', 'Pizza', 4.5),
('Punjabi Tadka', 'Vadodara', 'North Indian', 4.1),
('La Pinoz', 'Ahmedabad', 'Pizza', 4.3),
('South Kitchen', 'Surat', 'South Indian', 4.0),
('The Grand Thakar', 'Rajkot', 'Gujarati', 4.6);

UPDATE restaurants
SET rating = 4.8
WHERE restaurant_id = 2;

DELETE FROM restaurants
WHERE restaurant_id = 5;

SELECT * FROM restaurants
ORDER BY rating DESC;