from common import *
from decimal import Decimal

us = '''
*  Complex Operational - Add Event:

   As a: Administrator
 I want: To add a new event with its venue to generate tickets
So that: Vendors can easily have tickets for new events

'''

print(us)


def add_event(event_id, name, event_date, presale_code, venue_id, ticket_cost):
    if ticket_cost < 0:
        print("Ticket cost cannot be negative.")
        return

    # the database trigger will create tickets when the event is inserted
    with conn:
        query = '''
INSERT INTO Event (event_id, name, date, presale_code, venue_id)
VALUES (%s, %s, %s, %s, %s);
        '''
        cmd = cur.mogrify(query, (event_id, name, event_date, presale_code, venue_id))
        print_cmd(cmd)
        cur.execute(cmd)

        query = '''
UPDATE Ticket
   SET cost = %s
 WHERE event_id = %s;
        '''
        cmd = cur.mogrify(query, (ticket_cost, event_id))
        print_cmd(cmd)
        cur.execute(cmd)
        number_of_tickets = cur.rowcount

    print(f"Event added with {number_of_tickets} tickets.")
    query = '''
SELECT event_id, name, date, presale_code, venue_id
  FROM Event
 WHERE event_id = %s;
    '''
    cmd = cur.mogrify(query, (event_id,))
    print_cmd(cmd)
    cur.execute(cmd)
    print("Event after insertion:")
    show_table(cur.fetchall(), 'event_id name date presale_code venue_id')

    query = '''
SELECT event_id, seat_id, seat_type, cost, qr_code, availability, sale_type, scanned
  FROM Ticket
 WHERE event_id = %s
 ORDER BY seat_id;
    '''
    cmd = cur.mogrify(query, (event_id,))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    print("Tickets created by the trigger after pricing:")
    show_table(rows, 'event_id seat_id seat_type cost qr_code availability sale_type scanned')


event_id = input("Enter the new event ID: ")
name = input("Enter the event name: ")
event_date = input("Enter the event date and time (YYYY-MM-DD HH:MM): ")
presale_code = input("Enter the presale code: ")
venue_id = input("Enter the venue ID: ")
ticket_cost = Decimal(input("Enter the starting ticket cost: "))
add_event(event_id, name, event_date, presale_code, venue_id, ticket_cost)
