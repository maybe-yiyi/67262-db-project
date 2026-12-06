from common import *

us = '''
*  Complex Analytical - View Artist Revenue:

   As a: Administrator
 I want: To see how much ticket revenue each artist has made in the past year
So that: I can see the most profitable artists for Ticketmaster

'''


def view_artist_revenue():
    cols = 'artist_name ticket_revenue'

    # Sum the costs of tickets sold in the past year for each artist's events.
    query = '''
SELECT a.artist_name,
       SUM(t.cost) AS ticket_revenue
  FROM Artist AS a
       JOIN PerformingArtist AS pa ON a.artist_name = pa.artist_name
       JOIN Ticket AS t ON pa.event_id = t.event_id
       JOIN TicketTransaction AS tt ON t.event_id = tt.event_id AND t.seat_id = tt.seat_id
       JOIN Transaction AS tr ON tt.transaction_id = tr.transaction_id
 WHERE tr.date >= CURRENT_DATE - INTERVAL '1 year' AND
       tr.date <= CURRENT_DATE
 GROUP BY a.artist_name
 ORDER BY ticket_revenue DESC, a.artist_name;
    '''

    cmd = cur.mogrify(query, ())
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    show_table(rows, cols)

print(us)
view_artist_revenue()
