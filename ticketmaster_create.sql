-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-12-03 01:48:48.87

-- tables
-- Table: Artist
CREATE TABLE Artist (
    artist_name text  NOT NULL,
    genre text  NOT NULL,
    CONSTRAINT Artist_pk PRIMARY KEY (artist_name)
);

-- Table: Attraction
CREATE TABLE Attraction (
    event_id int  NOT NULL,
    type text  NOT NULL,
    CONSTRAINT Attraction_pk PRIMARY KEY (event_id)
);

-- Table: Concert
CREATE TABLE Concert (
    event_id int  NOT NULL,
    genre text  NOT NULL,
    CONSTRAINT Concert_pk PRIMARY KEY (event_id)
);

-- Table: Event
CREATE TABLE Event (
    event_id int  NOT NULL,
    name text  NOT NULL,
    date timestamp  NOT NULL,
    presale_code text  NOT NULL,
    venue_id int  NOT NULL,
    CONSTRAINT Event_pk PRIMARY KEY (event_id)
);

-- Table: FavoriteArtist
CREATE TABLE FavoriteArtist (
    user_id int  NOT NULL,
    artist_name text  NOT NULL,
    Artist_artist_name text  NOT NULL,
    CONSTRAINT FavoriteArtist_pk PRIMARY KEY (user_id,artist_name)
);

-- Table: FavoriteSportsTeam
CREATE TABLE FavoriteSportsTeam (
    user_id int  NOT NULL,
    team_name text  NOT NULL,
    CONSTRAINT FavoriteSportsTeam_pk PRIMARY KEY (user_id,team_name)
);

-- Table: FavoriteVenue
CREATE TABLE FavoriteVenue (
    user_id int  NOT NULL,
    venue_id int  NOT NULL,
    CONSTRAINT FavoriteVenue_pk PRIMARY KEY (user_id,venue_id)
);

-- Table: PlayingArtist
CREATE TABLE PlayingArtist (
    event_id int  NOT NULL,
    artist_name text  NOT NULL,
    CONSTRAINT PlayingArtist_pk PRIMARY KEY (event_id,artist_name)
);

-- Table: PlayingTeam
CREATE TABLE PlayingTeam (
    event_id int  NOT NULL,
    team_name text  NOT NULL,
    CONSTRAINT PlayingTeam_pk PRIMARY KEY (event_id,team_name)
);

-- Table: PriceHistory
CREATE TABLE PriceHistory (
    event_id int  NOT NULL,
    seat_id int  NOT NULL,
    date timestamp  NOT NULL,
    price money  NOT NULL,
    transaction_type Sale_Type  NOT NULL,
    CONSTRAINT PriceHistory_pk PRIMARY KEY (event_id,seat_id,date)
);

-- Table: SavedEvent
CREATE TABLE SavedEvent (
    user_id int  NOT NULL,
    event_id int  NOT NULL,
    CONSTRAINT SavedEvent_pk PRIMARY KEY (user_id,event_id)
);

-- Table: Seat
CREATE TABLE Seat (
    seat_id int  NOT NULL,
    venue_id int  NOT NULL,
    seat_number int  NULL,
    row_number int  NULL,
    section text  NOT NULL,
    CONSTRAINT Seat_pk PRIMARY KEY (seat_id)
);

-- Table: SportingEvent
CREATE TABLE SportingEvent (
    event_id int  NOT NULL,
    CONSTRAINT SportingEvent_pk PRIMARY KEY (event_id)
);

-- Table: SportsTeam
CREATE TABLE SportsTeam (
    team_name text  NOT NULL,
    sport text  NOT NULL,
    CONSTRAINT SportsTeam_pk PRIMARY KEY (team_name)
);

-- Table: Ticket
CREATE TABLE Ticket (
    event_id int  NOT NULL,
    seat_id int  NOT NULL,
    seat_type text  NOT NULL,
    cost money  NOT NULL,
    qr_code bytea  NOT NULL,
    availability Availability_Type  NOT NULL,
    sale_type Sale_Type  NOT NULL,
    scanned boolean  NOT NULL,
    User_user_id int  NOT NULL,
    CONSTRAINT Ticket_pk PRIMARY KEY (event_id,seat_id)
);

-- Table: TicketTransaction
CREATE TABLE TicketTransaction (
    transaction_id int  NOT NULL,
    event_id int  NOT NULL,
    seat_id int  NOT NULL,
    CONSTRAINT TicketTransaction_pk PRIMARY KEY (transaction_id,event_id,seat_id)
);

-- Table: Transaction
CREATE TABLE Transaction (
    transaction_id int  NOT NULL,
    amount money  NOT NULL,
    date date  NOT NULL,
    payment_method text  NOT NULL,
    user_id int  NOT NULL,
    CONSTRAINT Transaction_pk PRIMARY KEY (transaction_id)
);

-- Table: User
CREATE TABLE "User" (
    user_id int  NOT NULL,
    email text  NOT NULL,
    name text  NOT NULL,
    CONSTRAINT User_pk PRIMARY KEY (user_id)
);

-- Table: Venue
CREATE TABLE Venue (
    venue_id int  NOT NULL,
    name text  NOT NULL,
    location text  NOT NULL,
    max_capacity int  NOT NULL,
    CONSTRAINT Venue_pk PRIMARY KEY (venue_id)
);

-- foreign keys
-- Reference: Artist_PlayingArtist (table: PlayingArtist)
ALTER TABLE PlayingArtist ADD CONSTRAINT Artist_PlayingArtist
    FOREIGN KEY (artist_name)
    REFERENCES Artist (artist_name)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Attraction_Event (table: Attraction)
ALTER TABLE Attraction ADD CONSTRAINT Attraction_Event
    FOREIGN KEY (event_id)
    REFERENCES Event (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Concert_Event (table: Concert)
ALTER TABLE Concert ADD CONSTRAINT Concert_Event
    FOREIGN KEY (event_id)
    REFERENCES Event (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Event_SportingEvent (table: SportingEvent)
ALTER TABLE SportingEvent ADD CONSTRAINT Event_SportingEvent
    FOREIGN KEY (event_id)
    REFERENCES Event (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Event_Venue (table: Event)
ALTER TABLE Event ADD CONSTRAINT Event_Venue
    FOREIGN KEY (venue_id)
    REFERENCES Venue (venue_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteArist_Artist (table: FavoriteArtist)
ALTER TABLE FavoriteArtist ADD CONSTRAINT FavoriteArist_Artist
    FOREIGN KEY (artist_name)
    REFERENCES Artist (artist_name)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteArist_User (table: FavoriteArtist)
ALTER TABLE FavoriteArtist ADD CONSTRAINT FavoriteArist_User
    FOREIGN KEY (user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteMenu_User (table: FavoriteVenue)
ALTER TABLE FavoriteVenue ADD CONSTRAINT FavoriteMenu_User
    FOREIGN KEY (user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteSportsTeam_SportsTeam (table: FavoriteSportsTeam)
ALTER TABLE FavoriteSportsTeam ADD CONSTRAINT FavoriteSportsTeam_SportsTeam
    FOREIGN KEY (team_name)
    REFERENCES SportsTeam (team_name)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteSportsTeam_User (table: FavoriteSportsTeam)
ALTER TABLE FavoriteSportsTeam ADD CONSTRAINT FavoriteSportsTeam_User
    FOREIGN KEY (user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: FavoriteVenue_Venue (table: FavoriteVenue)
ALTER TABLE FavoriteVenue ADD CONSTRAINT FavoriteVenue_Venue
    FOREIGN KEY (venue_id)
    REFERENCES Venue (venue_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: PlayingArtist_Concert (table: PlayingArtist)
ALTER TABLE PlayingArtist ADD CONSTRAINT PlayingArtist_Concert
    FOREIGN KEY (event_id)
    REFERENCES Concert (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: PlayingTeam_SportingEvent (table: PlayingTeam)
ALTER TABLE PlayingTeam ADD CONSTRAINT PlayingTeam_SportingEvent
    FOREIGN KEY (event_id)
    REFERENCES SportingEvent (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: PlayingTeam_SportsTeam (table: PlayingTeam)
ALTER TABLE PlayingTeam ADD CONSTRAINT PlayingTeam_SportsTeam
    FOREIGN KEY (team_name)
    REFERENCES SportsTeam (team_name)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: PriceHistory_Ticket (table: PriceHistory)
ALTER TABLE PriceHistory ADD CONSTRAINT PriceHistory_Ticket
    FOREIGN KEY (event_id, seat_id)
    REFERENCES Ticket (event_id, seat_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: SavedEvent_Event (table: SavedEvent)
ALTER TABLE SavedEvent ADD CONSTRAINT SavedEvent_Event
    FOREIGN KEY (event_id)
    REFERENCES Event (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: SavedEvent_User (table: SavedEvent)
ALTER TABLE SavedEvent ADD CONSTRAINT SavedEvent_User
    FOREIGN KEY (user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Seat_Venue (table: Seat)
ALTER TABLE Seat ADD CONSTRAINT Seat_Venue
    FOREIGN KEY (venue_id)
    REFERENCES Venue (venue_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: TicketTransaction_Ticket (table: TicketTransaction)
ALTER TABLE TicketTransaction ADD CONSTRAINT TicketTransaction_Ticket
    FOREIGN KEY (seat_id, event_id)
    REFERENCES Ticket (seat_id, event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: TicketTransaction_Transaction (table: TicketTransaction)
ALTER TABLE TicketTransaction ADD CONSTRAINT TicketTransaction_Transaction
    FOREIGN KEY (transaction_id)
    REFERENCES Transaction (transaction_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Ticket_Event (table: Ticket)
ALTER TABLE Ticket ADD CONSTRAINT Ticket_Event
    FOREIGN KEY (event_id)
    REFERENCES Event (event_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Ticket_Seat (table: Ticket)
ALTER TABLE Ticket ADD CONSTRAINT Ticket_Seat
    FOREIGN KEY (seat_id)
    REFERENCES Seat (seat_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Ticket_User (table: Ticket)
ALTER TABLE Ticket ADD CONSTRAINT Ticket_User
    FOREIGN KEY (User_user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- Reference: Transaction_User (table: Transaction)
ALTER TABLE Transaction ADD CONSTRAINT Transaction_User
    FOREIGN KEY (user_id)
    REFERENCES "User" (user_id)  
    NOT DEFERRABLE 
    INITIALLY IMMEDIATE
;

-- End of file.

