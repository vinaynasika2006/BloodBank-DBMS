SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE request_blood(
    r_id NUMBER,
    h_id NUMBER,
    b_group VARCHAR2,
    units NUMBER
)
IS
    stock NUMBER;
BEGIN

SELECT units_available INTO stock
FROM Blood_Inventory
WHERE blood_group=b_group;

IF stock >= units THEN

INSERT INTO Blood_Request
VALUES (r_id,h_id,b_group,units,SYSDATE,'Approved');

DBMS_OUTPUT.PUT_LINE('Blood Request Approved');

ELSE

DBMS_OUTPUT.PUT_LINE('Not Enough Blood Available');

END IF;

END;
/