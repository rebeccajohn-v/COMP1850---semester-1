--Dan Okafor has a new number.
--Change it on Priya's 1 December row only.

UPDATE driver_rota SET mgr_phone = '0113 496 0999' WHERE driver_id = 3 AND shift_date = '2026-12-01';

SELECT DISTINCT mgr_phone FROM driver_rota WHERE driver_id = 3 AND shift_date = '2026-12-01';


--Leo Grant starts next week. He has no shifts yet. Add him to the rota.

--Amira's only shift is cancelled. Delete that row.
DELETE FROM driver_rota WHERE driver_id = 7;

--now all of her data is deleted when only the shift was cancelled.

