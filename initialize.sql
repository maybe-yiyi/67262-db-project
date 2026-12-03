-- drop database if it exists
DROP database if EXISTS ticketmaster;

-- create it fresh
CREATE database ticketmaster;
\c ticketmaster

CREATE TYPE Sale_Type AS ENUM('regular', 'resale', 'presale');
CREATE TYPE Availability_Type AS ENUM('available', 'reserved', 'unavailable');

\i ticketmaster_create.sql

\copy "User"(user_id, email, name) FROM data/users.csv csv header;
\copy Transaction(transaction_id, amount, date, payment_method, user_id) FROM data/transactions.csv csv header;
\copy Ticket(event_id, seat_id, seat_type, cost, qr_code, availability, sale_type, scanned) FROM data/tickets.csv csv header;
\copy TicketTransaction(transaction_id, event_id, seat_id, transaction_type) FROM data/tickettransactions.csv csv header;
\copy Event(event_id, name, date, presale_code, venue_id) FROM data/events.csv csv header;
\copy Concert(event_id) FROM data/concerts.csv csv header;
\copy Attraction(event_id, type) FROM data/attractions.csv csv header;
\copy SportingEvent(event_id) FROM data/sportingevents.csv csv header;
\copy Seat(seat_id, venue_id, seat_number, row_number, section) FROM data/seats.csv csv header;
\copy Venue(venue_id, name, location, max_capacity) FROM data/venues.csv csv header;
\copy FavoriteVenue(user_id, venue_id) FROM data/favoritevenues.csv csv header;
\copy FavoriteArtist(user_id, artist_name) FROM data/favoriteartists.csv csv header;
\copy FavoriteSportsTeam(user_id, team_name) FROM data/favoritesportsteams.csv csv header;
\copy SavedEvent(user_id, event_id) FROM data/savedevents.csv csv header;
\copy PriceHistory(event_id, seat_id, date, price, transaction_type) FROM data/pricehistories.csv csv header;
\copy PerformingArtist(event_id, artist_name) FROM data/performingartists.csv csv header;
\copy Artist(artist_name, genre) FROM data/artists.csv csv header;
\copy SportsTeam(team_name, sport) FROM data/sportsteams.csv csv header;
\copy PlayingTeam(event_id, team_name) FROM data/playingteams.csv csv header;
