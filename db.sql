-- Main user table (single user for the application owner)
CREATE TABLE app_user (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    organization VARCHAR(255)
);

-- Events table, linked to the app_user
CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_user(user_id) ON DELETE CASCADE,
    event_name VARCHAR(255) NOT NULL,
    event_date DATE NOT NULL,
    event_time TIME NOT NULL,
    location VARCHAR(255) NOT NULL,
    description TEXT
);
select * from events;
-- Ticket types for each event
CREATE TABLE tickets (
    ticket_id SERIAL PRIMARY KEY,
    event_id INTEGER REFERENCES events(event_id) ON DELETE CASCADE,
    ticket_type_name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity_available INTEGER NOT NULL,
    UNIQUE (event_id, ticket_type_name)
);
select * from tickets;
insert into tickets(event_id,ticket_type_name,price,quantity_available) values (1,'VIP',2500,5);

-- Attendees table to store registration details
CREATE TABLE attendees (
    attendee_id SERIAL PRIMARY KEY,
    event_id INTEGER REFERENCES events(event_id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL
);

-- Junction table to track which tickets an attendee purchased
CREATE TABLE attendee_tickets (
    attendee_id INTEGER REFERENCES attendees(attendee_id) ON DELETE CASCADE,
    ticket_id INTEGER REFERENCES tickets(ticket_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    PRIMARY KEY (attendee_id, ticket_id)
);