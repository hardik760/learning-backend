CREATE TABLE basics.app_events (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
     -- postgresql automatically creates UUID for any event user  does , we dont have to create manually 
    event_name TEXT NOT NULL,

    metadata JSONB DEFAULT '{}'::jsonb,

    -- '{}' -> Treat this value as PostgreSQL's JSONB type
    -- '{}'::jsonb -> Convert the string '{}' into JSONB

    -- If the user doesn't provide metadata, automatically store an empty JSON object.

    --This is very useful in backend development.
    --JSONB allows you to store JSON data inside PostgreSQ
    created_at TIMESTAMP DEFAULT NOW()
    -- Stores the date and time when the event was created.

);

INSERT INTO basics.app_events ( event_name, metadata)
VALUES 
(
      'sign_up',
      '{"browser": "chrome"}'
),
(
    'sign_in',
    '{"user":"hardik"}'
);


-- SELECT * FROM basics.app_events;

SELECT 
event_name,
metadata ->> 'browser' AS browser
FROM basics.app_events
WHERE metadata ? 'browser';


-- Go inside metadata and get the value associated with the key "browser"





