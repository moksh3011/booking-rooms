CREATE EXTENSION IF NOT EXISTS btree_gist;
CREATE TABLE users(
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE rooms (
    id BIGSERIAL PRIMARY KEY, 
    name VARCHAR(100) NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity>0)
);

CREATE TABLE bookings(
    id BIGSERIAL PRIMARY KEY,
    room_id BIGINT NOT NULL REFERENCES rooms(id),
    user_id BIGINT NOT NULL REFERENCES users(id),
    start_time TIMESTAMPTZ NOT NULL,
    end_time TIMESTAMPTZ NOT NULL,
    CHECK( end_time > start_time),
    EXCLUDE USING gist(
        room_id WITH =,      -- same room
        tstzrange(start_time, end_time) WITH &&   -- overlapping time
         ) 
);