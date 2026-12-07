-- 1. Create trigger function
CREATE OR REPLACE FUNCTION update_baggage_date()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_DATE;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- 2. Create trigger
CREATE TRIGGER baggage_update_trigger
BEFORE UPDATE ON baggage_check
FOR EACH ROW
WHEN (OLD.check_result IS DISTINCT FROM NEW.check_result)
EXECUTE FUNCTION update_baggage_date();


-- 3. Check current data
SELECT baggage_check_id, check_result, updated_at
FROM baggage_check
ORDER BY baggage_check_id;


-- 4. Check specific record
SELECT baggage_check_id, check_result, updated_at
FROM baggage_check
WHERE baggage_check_id = 1;


-- 5. Update multiple records
UPDATE baggage_check
SET check_result = 'Failed'
WHERE baggage_check_id IN (1, 2, 3);


-- 6. Check final results
SELECT baggage_check_id, check_result, updated_at
FROM baggage_check
WHERE baggage_check_id IN (1, 2, 3);
