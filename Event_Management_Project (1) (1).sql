DROP TABLE Employee CASCADE CONSTRAINTS;
DROP TABLE Manager CASCADE CONSTRAINTS;
DROP TABLE Stuff CASCADE CONSTRAINTS;

DROP TABLE Venue CASCADE CONSTRAINTS;
DROP TABLE Catering CASCADE CONSTRAINTS;
DROP TABLE Logistics CASCADE CONSTRAINTS;

DROP TABLE Event CASCADE CONSTRAINTS;
DROP TABLE Cashflow CASCADE CONSTRAINTS;
DROP TABLE Feedback CASCADE CONSTRAINTS;

DROP TABLE Client CASCADE CONSTRAINTS;
DROP TABLE Guest CASCADE CONSTRAINTS;

DROP TABLE Sponsor CASCADE CONSTRAINTS;
DROP TABLE Funds CASCADE CONSTRAINTS;

DROP TABLE USERS CASCADE CONSTRAINTS;


CREATE TABLE Employee(
    emp_id VARCHAR2(5) NOT NULL,
    emp_name VARCHAR2(100),
    emp_address VARCHAR2(200),
    emp_contact VARCHAR2(15),
    emp_age NUMBER,
    emp_role VARCHAR2(25),
    emp_venue VARCHAR2(5),
    joining_date DATE,
    CONSTRAINT  emp_id_PK PRIMARY KEY (emp_id)
);

CREATE TABLE Manager (
    emp_id VARCHAR2(5) NOT NULL,
    emp_pass VARCHAR2(5) NOT NULL,
    stuff_count NUMBER,
    manager_salary NUMBER,
    reg_no VARCHAR2(20),
    CONSTRAINT emp_id_PK_MANAGER PRIMARY KEY (emp_id),
    CONSTRAINT emp_id_FK_MANAGER foreign key (emp_id)
    REFERENCES Employee(emp_id) ON DELETE CASCADE
);

CREATE TABLE Stuff(
    emp_id VARCHAR2(5) NOT NULL,
    stuff_rank VARCHAR2(25),
    emp_rating NUMBER,
    special_skills VARCHAR2(100),
    salary_event NUMBER,
    CONSTRAINT emp_id_PK_Stuff PRIMARY KEY (emp_id),
    CONSTRAINT emp_id_FK_Stuff foreign key (emp_id)
    REFERENCES Employee(emp_id) ON DELETE CASCADE
);

CREATE TABLE Catering (
    meal_id VARCHAR2(5) NOT NULL,
    meal_name VARCHAR2(25),
    meal_type VARCHAR2(25),
    meal_cost NUMBER,
    catering_company VARCHAR2(100),
    CONSTRAINT meal_id_PK PRIMARY KEY (meal_id)
);

CREATE TABLE Venue(
    venue_id VARCHAR2(5) NOT NULL,
    venue_name VARCHAR2(100),
    venue_capacity NUMBER,
    manager_id VARCHAR2(5),
    event_type VARCHAR2(25),
    venue_cost NUMBER,
    house VARCHAR2(100),
    road VARCHAR2(100),
    city VARCHAR2(100),
    CONSTRAINT venue_id_PK PRIMARY KEY (venue_id),
    CONSTRAINT manager_id_FK foreign key (manager_id)
    REFERENCES Manager(emp_id) ON DELETE CASCADE
);

CREATE TABLE Event(
    event_id VARCHAR(5) NOT NULL,
    event_name VARCHAR2(25),
    event_type VARCHAR2(25),
    event_date DATE,
    venue_id VARCHAR2(5),
    meal_id VARCHAR2(5),
    guest_count NUMBER,
    ticket_cost NUMBER,
    CONSTRAINT event_id_PK PRIMARY KEY (event_id),
    
    CONSTRAINT venue_id_FK foreign key (venue_id)
    REFERENCES Venue(venue_id) ON DELETE CASCADE,
    
    CONSTRAINT meal_id_FK foreign key (meal_id)
    REFERENCES Catering(meal_id) ON DELETE CASCADE,
    
    CONSTRAINT event_type_CK CHECK (event_type IN ('WEDDING', 'BIRTHDAY', 'ANNIVERSARIES', 'MEETING', 'SEMINAR', 'WORKSHOPS', 'COMEDY_SHOWS')),
    CONSTRAINT ALREADY_BOOKED UNIQUE (venue_id, event_date, event_type)
);

CREATE TABLE Client(
    client_id VARCHAR(5) NOT NULL,
    client_pass VARCHAR2(5) NOT NULL,
    client_name VARCHAR2(100),
    client_address VARCHAR2(200),
    client_contact VARCHAR2(15),
    CONSTRAINT client_id_PK PRIMARY KEY (client_id)
);

CREATE TABLE Guest(
    guest_id VARCHAR(5) NOT NULL,
    guest_name VARCHAR2(100),
    guest_contact VARCHAR2(15),
    event_id VARCHAR(5),
    client_id VARCHAR(5),
    CONSTRAINT guest_id_PK PRIMARY KEY (guest_id),
    CONSTRAINT event_id_FK foreign key (event_id)
    REFERENCES Event(event_id) ON DELETE CASCADE,
    CONSTRAINT client_id_FK foreign key (client_id)
    REFERENCES Client(client_id) ON DELETE CASCADE
);

CREATE TABLE Sponsor (
    sponsor_id VARCHAR2(5),
    house VARCHAR2(25),
    sponsor_funding NUMBER,
    event_id VARCHAR(5),
    CONSTRAINT sponsor_id PRIMARY KEY (sponsor_id),
    CONSTRAINT event_id_FK_sponsorT foreign key (event_id)
    REFERENCES Event(event_id) ON DELETE CASCADE
);

CREATE TABLE Cashflow (
    payment_id VARCHAR2(5) NOT NULL,
    client_id VARCHAR2(5),
    food_cost NUMBER,
    venue_cost NUMBER,
    ticket_earning NUMBER,
    sponsor_funding NUMBER,
    payment_method VARCHAR2(20),
    CONSTRAINT payment_id_PK PRIMARY KEY (payment_id),
    
    CONSTRAINT client_id_FK_cashflow foreign key (client_id)
    REFERENCES Client(client_id) ON DELETE CASCADE
);

CREATE TABLE Feedback (
    event_id VARCHAR(5),
    client_id VARCHAR2(5),
    recommendation VARCHAR2(100),
    review VARCHAR2(200),
    rating NUMBER,
    CONSTRAINT event_id_PK_feedback PRIMARY KEY (event_id),
    
    CONSTRAINT client_id_FK_feedback foreign key (client_id)
    REFERENCES Client(client_id) ON DELETE CASCADE,
    
    CONSTRAINT event_id_FK_feedback foreign key (event_id)
    REFERENCES Event(event_id) ON DELETE CASCADE
);

CREATE TABLE Funds (
    client_id VARCHAR2(5),
    sponsor_id VARCHAR2(5),
    CONSTRAINT CLIENT_ID_SPONSOR_ID_PK PRIMARY KEY (CLIENT_ID, SPONSOR_ID),
    
    CONSTRAINT client_id_FK_funds foreign key (client_id)
    REFERENCES Client(client_id) ON DELETE CASCADE,
    
    CONSTRAINT sponsor_id_FK_funds foreign key (sponsor_id)
    REFERENCES Sponsor(sponsor_id) ON DELETE CASCADE
);

CREATE TABLE Logistics(
    venue_id VARCHAR2(5),
    object_type VARCHAR2(25),
    quantity NUMBER,
    status VARCHAR2(10),
    CONSTRAINT venue_id_PK_logistics PRIMARY KEY (venue_id,object_type),
    CONSTRAINT venue_id_FK_logistics FOREIGN KEY (venue_id)
    REFERENCES VENUE (venue_id)
);

CREATE TABLE USERS(
    user_id varchar2(10),
    user_pass varchar2(10),
    user_role varchar2(10),
    Constraints CHK_USER_PK Primary Key(user_id),
    Constraints CHK_USER_ROLE Check(user_role in('ADMIN','MANAGER','CLIENT'))
);

SELECT * FROM Event;
SELECT * FROM Venue;
SELECT * FROM Client;
SELECT * FROM Employee;
SELECT * FROM Manager;
SELECT * FROM Stuff;
SELECT * FROM Guest;
SELECT * FROM Sponsor;
SELECT * FROM Feedback;
SELECT * FROM Cashflow;
SELECT * FROM Catering;
SELECT * FROM Funds;
SELECT * FROM Logistics;

commit;











