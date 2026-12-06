from common import *

us = '''
*  Fifth user story:

   As a: Vendor
 I want: To see the venues that are the most favorited by users

So that: I can see the recent popular locations to plan out where a tour should go

'''

print(us)

def view_favorite_venues(number_of_venues):

    # Show favorite venues
    query = f'''
        SELECT v.name, COUNT(f.user_id) AS times_favorited
        FROM FavoriteVenue as f
        JOIN Venue as v ON f.venue_id = v.venue_id
        GROUP BY v.venue_id, v.name
        ORDER BY COUNT(f.user_id) DESC
        LIMIT {number_of_venues}
    '''

    cols = "venue_name, times_favorited"

    cmd = cur.mogrify(query, ())
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    show_table(rows, cols)

number_of_venues = int(input("Enter the number of top favorited venues you want to view: "))

view_favorite_venues(number_of_venues)