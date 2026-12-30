-- Source data in Cassandra.
CREATE KEYSPACE IF NOT EXISTS shop WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

CREATE TABLE IF NOT EXISTS shop.users (
    user_id int PRIMARY KEY,
    name text,
    email text,
    plan text
);

INSERT INTO shop.users (user_id, name, email, plan) VALUES (1, 'Rick Sanchez', 'rick@example.com', 'pro');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (2, 'Morty Smith', 'morty@example.com', 'free');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (3, 'Summer Smith', 'summer@example.com', 'pro');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (4, 'Rust Cohle', 'rust@example.com', 'free');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (5, 'Marty Hart', 'marty@example.com', 'pro');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (6, 'Lorne Malvo', 'lorne@example.com', 'free');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (7, 'Lester Nygaard', 'lester@example.com', 'pro');
INSERT INTO shop.users (user_id, name, email, plan) VALUES (8, 'Molly Solverson', 'molly@example.com', 'pro');
-- A trial account that expires in 7 days. The Migrator keeps its TTL.
INSERT INTO shop.users (user_id, name, email, plan) VALUES (9, 'Gus Grimly', 'gus@example.com', 'trial') USING TTL 604800;
