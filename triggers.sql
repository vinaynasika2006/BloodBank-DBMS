-- Trigger to increase stock after donation

CREATE OR REPLACE TRIGGER update_stock_after_donation
AFTER INSERT ON Donation
FOR EACH ROW
BEGIN
    UPDATE Blood_Inventory
    SET units_available = units_available + :NEW.units
    WHERE blood_group = :NEW.blood_group;
END;
/

-- Trigger to decrease stock after hospital request

CREATE OR REPLACE TRIGGER update_stock_after_request
AFTER INSERT ON Blood_Request
FOR EACH ROW
BEGIN
    UPDATE Blood_Inventory
    SET units_available = units_available - :NEW.units_requested
    WHERE blood_group = :NEW.blood_group;
END;
/