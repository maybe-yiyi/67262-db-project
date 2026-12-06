from common import *

us = '''
*  Complex Operational - Run Presales:

   As a: Vendor
 I want: To allocate a certain number of certain seats to presale
So that: I can make some tickets available to fan club members early

'''

print(us)


def run_presale(event_id, section, number_of_tickets):
    if number_of_tickets <= 0:
        print("Enter a positive number of tickets.")
        return

    # Choose available regular-sale tickets in the requested section.
    query = '''
SELECT t.seat_id
  FROM Ticket AS t
       JOIN Seat AS s ON t.seat_id = s.seat_id
 WHERE t.event_id = %s AND s.section ILIKE %s
   AND t.availability = 'available' AND t.sale_type = 'regular'
 ORDER BY t.seat_id
 LIMIT %s;
    '''
    cmd = cur.mogrify(query, (event_id, section, number_of_tickets))
    print_cmd(cmd)
    cur.execute(cmd)
    seat_ids = [row[0] for row in cur.fetchall()]

    if len(seat_ids) < number_of_tickets:
        print(f"Only {len(seat_ids)} eligible tickets found. No tickets changed.")
        return

    query = '''
UPDATE Ticket
   SET sale_type = 'presale'
 WHERE event_id = %s AND seat_id = ANY(%s)
   AND availability = 'available' AND sale_type = 'regular';
    '''
    cmd = cur.mogrify(query, (event_id, seat_ids))
    print_cmd(cmd)
    cur.execute(cmd)
    print(f"Allocated {cur.rowcount} tickets to presale.")

    query = '''
SELECT event_id, seat_id, cost, availability, sale_type
  FROM Ticket
 WHERE event_id = %s AND seat_id = ANY(%s)
 ORDER BY seat_id;
    '''
    cmd = cur.mogrify(query, (event_id, seat_ids))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    show_table(rows, 'event_id seat_id cost availability sale_type')


event_id = input("Enter the event ID: ")
section = input("Enter the seating section: ")
number_of_tickets = int(input("Enter the number of tickets to allocate to presale: "))
run_presale(event_id, section, number_of_tickets)
