CONNECT user1/User1_123@localhost:1521/FREEPDB1;

CREATE OR REPLACE TRIGGER trg_shipments_log
AFTER INSERT OR UPDATE ON Shipments
FOR EACH ROW
DECLARE
    v_action VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
    END IF;

    INSERT INTO Shipments_LOG (LogID, ShipmentID, ActionType, ActionTime)
    VALUES (shipments_log_seq.NEXTVAL, :NEW.ShipmentID, v_action, SYSTIMESTAMP);
END;
/

SHOW ERRORS
