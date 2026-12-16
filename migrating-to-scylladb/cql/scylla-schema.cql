-- Target schema in ScyllaDB: same table, replication chosen for the target cluster.
CREATE KEYSPACE IF NOT EXISTS shop WITH replication = {'class': 'NetworkTopologyStrategy', 'replication_factor': 1};

CREATE TABLE IF NOT EXISTS shop.users (
    user_id int PRIMARY KEY,
    name text,
    email text,
    plan text
);
