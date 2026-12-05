from common import *

us = '''
*  Third user story:

   As a: Customer
 I want: To save events for future reference

So that: I can easily find and purchase the tickets in the future

'''

print(us)

def save_event(p_user_id, p_event_id):

    # Insert saved event
    cur.execute("""
        INSERT INTO SavedEvent
        (user_id, event_id)
        VALUES (%s, %s)
    """, (p_user_id, p_event_id))

    # Show saved event
    cur.execute("""
        SELECT user_id, event_id
        FROM SavedEvent
        WHERE user_id = %s AND event_id = %s
    """, (p_user_id, p_event_id))

    rows = cur.fetchall()

    cols = "user_id event_id"

    pp(rows)
    show_table(rows, cols)

user_id = input("Enter your user ID (number 1-15): ")
event_id = input("Enter the event ID you want to save (number from 1-6): ")

save_event(user_id, event_id)