from common import *

us = '''
*  Complex Analytical - Check Price History:

   As a: Customer
 I want: To know whether dynamic ticket prices have trended up or down in the past week
So that: I can try to time ticket purchases for when they are at their lowest prices

'''

print(us)

def check_price_history(event_id):
    # Compare the same seat and sale type so different tickets are not mistaken for price changes
    query = '''
WITH weekly_prices AS (
    SELECT seat_id, transaction_type, date, price::numeric AS price,
           ROW_NUMBER() OVER earliest_first AS first_row,
           ROW_NUMBER() OVER latest_first AS last_row
      FROM PriceHistory
     WHERE event_id = %s
       AND date >= CURRENT_TIMESTAMP - INTERVAL '7 days'
       AND date <= CURRENT_TIMESTAMP
    WINDOW earliest_first AS (
               PARTITION BY seat_id, transaction_type ORDER BY date
           ),
           latest_first AS (
               PARTITION BY seat_id, transaction_type ORDER BY date DESC
           )
), summary AS (
    SELECT seat_id, transaction_type, COUNT(*) AS observations,
           MIN(date) AS first_recorded, MAX(date) AS last_recorded,
           MAX(price) FILTER (WHERE first_row = 1) AS first_price,
           MAX(price) FILTER (WHERE last_row = 1) AS latest_price,
           MIN(price) AS lowest_price
      FROM weekly_prices
     GROUP BY seat_id, transaction_type
)
SELECT seat_id, transaction_type, observations, first_recorded, last_recorded,
       first_price, latest_price, lowest_price,
       latest_price - first_price AS price_change,
       ROUND(100 * (latest_price - first_price) / NULLIF(first_price, 0), 2)
           AS percent_change,
       CASE WHEN observations < 2 THEN 'Insufficient history'
            WHEN latest_price > first_price THEN 'Up'
            WHEN latest_price < first_price THEN 'Down'
            ELSE 'Unchanged'
       END AS trend
  FROM summary
 ORDER BY seat_id, transaction_type;
    '''
    cmd = cur.mogrify(query, (event_id,))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    if not rows:
        print("No price history recorded for this event in the past seven days.")
        return
    show_table(rows, 'seat_id sale_type observations first_recorded last_recorded '
                     'first_price latest_price lowest_price price_change percent_change trend')


event_id = int(input("Enter the event ID to check: "))
check_price_history(event_id)
