-- Insert Blood Inventory

INSERT INTO Blood_Inventory VALUES ('A+',10);
INSERT INTO Blood_Inventory VALUES ('A-',5);
INSERT INTO Blood_Inventory VALUES ('B+',8);
INSERT INTO Blood_Inventory VALUES ('B-',3);
INSERT INTO Blood_Inventory VALUES ('O+',15);
INSERT INTO Blood_Inventory VALUES ('O-',4);
INSERT INTO Blood_Inventory VALUES ('AB+',6);
INSERT INTO Blood_Inventory VALUES ('AB-',2);


-- Insert Donors

INSERT INTO Donor VALUES
(1,'Rahul Sharma',25,'Male','A+','9876543210','Chennai',SYSDATE-90);

INSERT INTO Donor VALUES
(2,'Priya Reddy',22,'Female','O+','9123456780','Hyderabad',SYSDATE-60);

INSERT INTO Donor VALUES
(3,'Arjun Kumar',30,'Male','B+','9988776655','Bangalore',SYSDATE-120);


-- Insert Hospitals

INSERT INTO Hospital VALUES
(101,'Apollo Hospital','Chennai','9000011111');

INSERT INTO Hospital VALUES
(102,'Care Hospital','Hyderabad','9000022222');

INSERT INTO Hospital VALUES
(103,'Fortis Hospital','Bangalore','9000033333');

COMMIT;