-- PART (i): Open three independent SQL Developer connections to FREEPDB1.
-- First run 00_setup.sql once to grant USER2 the privileges needed by the demos.
-- Do not run these session steps in one worksheet: each transaction must stay
-- open while another connection tries to update the same row.
--
-- SESSION A: connect as USER1/User1_123@localhost:1521/FREEPDB1, then run:
--   UPDATE Shipments SET Quantity=Quantity+1 WHERE ShipmentID=1;
-- Leave the transaction uncommitted.
--
-- SESSION B: connect as USER2/User2_New2026@localhost:1521/FREEPDB1, then run:
--   UPDATE USER1.Shipments SET Quantity=Quantity+2 WHERE ShipmentID=1;
-- This statement should wait. Leave it waiting.
--
-- SESSION C: connect as MANAGER_USER/Manager123@localhost:1521/FREEPDB1,
-- then run the monitor query below while SESSION B is waiting.
-- Prerequisite: ShipmentID=1 must exist.

CONNECT MANAGER_USER/Manager123@localhost:1521/FREEPDB1;

SELECT w.SID WAITER_SID,w.SERIAL# WAITER_SERIAL,w.USERNAME WAITER_USER,
       b.SID BLOCKER_SID,b.SERIAL# BLOCKER_SERIAL,b.USERNAME BLOCKER_USER,
       w.EVENT,w.SECONDS_IN_WAIT
FROM SYS.V_$SESSION w JOIN SYS.V_$SESSION b ON b.SID=w.BLOCKING_SESSION
WHERE w.BLOCKING_SESSION_STATUS='VALID';

-- After recording the SIDs, commit SESSION A. SESSION B then resumes;
-- commit or roll back SESSION B after the UPDATE completes.
