from common import *

us = '''
*  Third user story:

   As a: Customer
 I want: To view artists for a given genre

So that: I can discover music artists whose concerts I may want to attend

'''

print(us)

def discover_artists(p_genre):

    # Show artists for the given genre
    query = f'''
        SELECT artist_name
        FROM Artist
        WHERE genre ILIKE %s
    '''

    cols = "artist_name"

    cmd = cur.mogrify(query, (f'%{p_genre}%',))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    show_table(rows, cols)

genre = input("Enter the genre for artists you want to view: ")

discover_artists(genre)