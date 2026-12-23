CREATE DATABASE EventProDB;
USE EventProDB;
CREATE TABLE Venue (
    VenueID INT AUTO_INCREMENT PRIMARY KEY,
    VenueName VARCHAR(100),
    City VARCHAR(50),
    Capacity INT CHECK (Capacity > 0)
);
CREATE TABLE Event (
    EventID INT AUTO_INCREMENT PRIMARY KEY,
    EventName VARCHAR(150),
    VenueID INT,
    EventDate DATETIME,
    TicketsSold INT DEFAULT 0,
    Status VARCHAR(20) DEFAULT 'Scheduled',

    FOREIGN KEY (VenueID) REFERENCES Venue(VenueID)
);
CREATE TABLE Attendee (
    AttendeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);
CREATE TABLE Ticket (
    TicketID INT AUTO_INCREMENT PRIMARY KEY,
    EventID INT,
    AttendeeID INT,
    TicketType VARCHAR(30),
    Price DECIMAL(10,2) CHECK (Price >= 0),
    PurchaseDate DATETIME,

    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (AttendeeID) REFERENCES Attendee(AttendeeID)
);
CREATE TABLE Vendor (
    VendorID INT AUTO_INCREMENT PRIMARY KEY,
    VendorName VARCHAR(100),
    ServiceType VARCHAR(50)
);

CREATE TABLE VendorBooking (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    EventID INT,
    VendorID INT,
    BookingDate DATE,
    Cost DECIMAL(10,2),

    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (VendorID) REFERENCES Vendor(VendorID)
);
SHOW TABLES;
DESC Venue;
DESC Event;
DESC Attendee;
DESC Ticket;
DESC Vendor;
DESC VendorBooking;
