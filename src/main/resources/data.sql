-- Sample Data for Movie Booking System

-- 1. Insert Movies
INSERT INTO movies (title, description, duration_minutes) VALUES 
('Inception', 'A thief who steals corporate secrets through the use of dream-sharing technology.', 148),
('Interstellar', 'A team of explorers travel through a wormhole in space in an attempt to ensure humanity''s survival.', 169);

-- 2. Insert Theaters
INSERT INTO theaters (name, address) VALUES 
('Grand Cinema', '123 Movie Lane, Film City'),
('Star Theater', '456 Galaxy Road, Space Town'),
('Metro Multiplex', '789 Urban Street, Downtown');

-- 3. Insert Studios
INSERT INTO studios (name, theater_id) VALUES 
('Studio A', 1),
('Studio B', 2),
('Studio C', 3);

-- 4. Insert Seats (8 seats per studio for simplicity)
-- Studio A (IDs 1-8)
INSERT INTO seats (seat_row, seat_number, studio_id) VALUES 
('A', 1, 1), ('A', 2, 1), ('A', 3, 1), ('A', 4, 1),
('B', 1, 1), ('B', 2, 1), ('B', 3, 1), ('B', 4, 1);
-- Studio B (IDs 9-16)
INSERT INTO seats (seat_row, seat_number, studio_id) VALUES 
('A', 1, 2), ('A', 2, 2), ('A', 3, 2), ('A', 4, 2),
('B', 1, 2), ('B', 2, 2), ('B', 3, 2), ('B', 4, 2);
-- Studio C (IDs 17-24)
INSERT INTO seats (seat_row, seat_number, studio_id) VALUES 
('A', 1, 3), ('A', 2, 3), ('A', 3, 3), ('A', 4, 3),
('B', 1, 3), ('B', 2, 3), ('B', 3, 3), ('B', 4, 3);

-- 5. Insert Showtimes
INSERT INTO showtimes (start_time, movie_id, studio_id) VALUES 
('2026-04-25 18:00:00', 1, 1), -- Inception in Studio A
('2026-04-25 19:00:00', 2, 2), -- Interstellar in Studio B
('2026-04-25 20:00:00', 1, 3); -- Inception in Studio C

-- 6. Insert Users
INSERT INTO users (username, email) VALUES 
('alice', 'alice@example.com'),
('bob', 'bob@example.com'),
('charlie', 'charlie@example.com'),
('david', 'david@example.com'),
('eve', 'eve@example.com');

-- 7. Insert 10 Bookings and their corresponding seats
-- Booking 1: Alice, Showtime 1, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (1, 1);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (1, 1, 1), (1, 2, 1);

-- Booking 2: Bob, Showtime 1, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (2, 1);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (2, 3, 1), (2, 4, 1);

-- Booking 3: Charlie, Showtime 2, 1 seat
INSERT INTO bookings (user_id, showtime_id) VALUES (3, 2);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (3, 9, 2);

-- Booking 4: David, Showtime 2, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (4, 2);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (4, 10, 2), (4, 11, 2);

-- Booking 5: Eve, Showtime 3, 4 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (5, 3);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (5, 17, 3), (5, 18, 3), (5, 19, 3), (5, 20, 3);

-- Booking 6: Alice, Showtime 2, 1 seat
INSERT INTO bookings (user_id, showtime_id) VALUES (1, 2);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (6, 12, 2);

-- Booking 7: Bob, Showtime 3, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (2, 3);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (7, 21, 3), (7, 22, 3);

-- Booking 8: Charlie, Showtime 1, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (3, 1);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (8, 5, 1), (8, 6, 1);

-- Booking 9: David, Showtime 3, 2 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (4, 3);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (9, 23, 3), (9, 24, 3);

-- Booking 10: Eve, Showtime 2, 3 seats
INSERT INTO bookings (user_id, showtime_id) VALUES (5, 2);
INSERT INTO booking_seats (booking_id, seat_id, showtime_id) VALUES (10, 13, 2), (10, 14, 2), (10, 15, 2);
