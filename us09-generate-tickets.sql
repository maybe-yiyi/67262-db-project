CREATE OR REPLACE FUNCTION generate_event_tickets()
RETURNS trigger
LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO Ticket
        (event_id, seat_id, seat_type, cost, qr_code,
         availability, sale_type, scanned)
    SELECT NEW.event_id, s.seat_id, 'standard', 0,
           'event-' || NEW.event_id || '-seat-' || s.seat_id,
           'available', 'regular', false
      FROM Seat AS s
     WHERE s.venue_id = NEW.venue_id;

    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS event_generate_tickets ON Event;
CREATE TRIGGER event_generate_tickets
AFTER INSERT ON Event
FOR EACH ROW
EXECUTE FUNCTION generate_event_tickets();
