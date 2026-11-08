-- TASK 4: FINAL TESTING

-- Run the complete SQL file from top to bottom twice.

-- JANUARY SUMMARY
CALL monthly_fee_summary(1, 2026);

-- Hand Calculation: January (5 payments)
-- 1500 + 2500 + 800 + 1500 + 2500 = 8800
-- Expected Grand Total = 8800


-- FEBRUARY SUMMARY
CALL monthly_fee_summary(2, 2026);

-- Hand Calculation: February (4 payments after deleting payment 10)
-- 800 + 1500 + 2500 + 800 = 5600
-- Expected Grand Total = 5600