-- Blood Bank Management System Schema

CREATE TABLE Donor (
    donor_id NUMBER PRIMARY
     KEY,
    name VARCHAR2(50),
    age NUMBER,
    gender VARCHAR2(10),
    blood_group VARCHAR2(5),
    phone VARCHAR2(15),
    city VARCHAR2(50),
    last_donation DATE
);

CREATE TABLE Hospital (
    hospital_id NUMBER PRIMARY KEY,
    hospital_name VARCHAR2(100),
    city VARCHAR2(50),
    contact VARCHAR2(15)
);

CREATE TABLE Blood_Inventory (
    blood_group VARCHAR2(5) PRIMARY KEY,
    units_available NUMBER
);

CREATE TABLE Donation (
    donation_id NUMBER PRIMARY KEY,
    donor_id NUMBER,
    blood_group VARCHAR2(5),
    units NUMBER,
    donation_date DATE,
    FOREIGN KEY (donor_id) REFERENCES Donor(donor_id)
);

CREATE TABLE Blood_Request (
    request_id NUMBER PRIMARY KEY,
    hospital_id NUMBER,
    blood_group VARCHAR2(5),
    units_requested NUMBER,
    request_date DATE,
    status VARCHAR2(20),
    FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id)
);