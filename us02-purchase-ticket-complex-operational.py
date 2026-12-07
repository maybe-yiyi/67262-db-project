
from common import *
from datetime import date

us = '''
*  Second user story:

   As a: Customer
 I want: To  complete a ticket transaction with a chosen payment method
So that: I can have purchased tickets for an event

'''

print(us)

def purchase_ticket(p_user_id, p_event_id, p_seat_id, p_payment_method):

    # Get next transaction ID
    cur.execute("""
        SELECT COALESCE(MAX(transaction_id), 0) + 1
        FROM Transaction
    """)
    transaction_id = cur.fetchone()[0]

    # Get ticket information
    cur.execute("""
        SELECT cost, sale_type
        FROM Ticket
        WHERE event_id = %s
          AND seat_id = %s
    """, (p_event_id, p_seat_id))

    result = cur.fetchone()

    if result is None:
        print("Ticket not found.")
        return

    cost, sale_type = result

    purchase_date = date.today()

    # Insert transaction
    cur.execute("""
        INSERT INTO Transaction
        (transaction_id, amount, date, payment_method, user_id)
        VALUES (%s, %s, %s, %s, %s)
    """, (
        transaction_id,
        cost,
        purchase_date,
        p_payment_method,
        p_user_id
    ))

    # Insert ticket transaction
    cur.execute("""
        INSERT INTO TicketTransaction
        (transaction_id, event_id, seat_id, transaction_type)
        VALUES (%s, %s, %s, %s)
    """, (
        transaction_id,
        p_event_id,
        p_seat_id,
        sale_type
    ))

    # Reserve ticket
    cur.execute("""
        UPDATE Ticket
        SET availability = 'reserved'
        WHERE event_id = %s
          AND seat_id = %s
    """, (
        p_event_id,
        p_seat_id
    ))

    conn.commit()

    # Show transaction
    cur.execute("""
        SELECT transaction_id,
               amount,
               date,
               payment_method,
               user_id
        FROM Transaction
        WHERE transaction_id = %s
    """, (transaction_id,))

    rows = cur.fetchall()

    cols = "transaction_id amount date payment_method user_id"

    pp(rows)
    show_table(rows, cols)

    # Show the ticket-to-transaction link created by the purchase.
    cur.execute("""
        SELECT transaction_id, event_id, seat_id, transaction_type
        FROM TicketTransaction
        WHERE transaction_id = %s
    """, (transaction_id,))
    print("TicketTransaction after purchase:")
    show_table(cur.fetchall(), "transaction_id event_id seat_id transaction_type")

    # Read the stored ticket state after reserving it.
    cur.execute("""
        SELECT event_id, seat_id, seat_type, cost, qr_code,
               availability, sale_type, scanned
        FROM Ticket
        WHERE event_id = %s AND seat_id = %s
    """, (p_event_id, p_seat_id))
    print("Ticket after purchase:")
    show_table(cur.fetchall(),
               "event_id seat_id seat_type cost qr_code availability sale_type scanned")

purchase_ticket(1, 1, 21, "Credit Card")
