from common import *

us = '''
*  Simple Operational - Scan Tickets:

   As a: Vendor
 I want: To be able to scan live QR codes for tickets
So that: I can easily and quickly process ticket holders on event day

'''

print(us)

# Takes a QR code and returns if it exists, and if it does, mark it as scanned
def scan_ticket(ticket_code):
    cols = 'qr_code scanned'

    query = '''
SELECT qr_code, scanned
  FROM Ticket
 WHERE qr_code = %s AND NOT scanned;
    '''

    cmd = cur.mogrify(query, (ticket_code,))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    if not rows:
        print("Ticket not found or already scanned.")
        return

    query = '''
UPDATE Ticket
   SET scanned = true
 WHERE qr_code = %s AND NOT scanned;
    '''
    cmd = cur.mogrify(query, (ticket_code,))
    print_cmd(cmd)
    cur.execute(cmd)

    query = '''
SELECT qr_code, scanned
  FROM Ticket
 WHERE qr_code = %s;
    '''
    cmd = cur.mogrify(query, (ticket_code,))
    print_cmd(cmd)
    cur.execute(cmd)
    rows = cur.fetchall()
    pp(rows)
    show_table(rows, cols)

qr_code = input("Enter the QR code: ")
scan_ticket(qr_code)
