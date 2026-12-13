-- =====================================================
-- Step 3: data refresh before the presentation
-- Run as root AFTER 2_fill_data.sql.
--
-- Problem: the test data was created at the end of November. Every open
-- sample is due 14 days after its creation_date, so by mid-December almost
-- all open samples would show "Overdue".
--
-- Solution: move ALL dates of ALL samples forward by the same number of days,
-- so that the newest sample was registered today.
-- Because every date moves by the same amount, nothing else changes:
--   - turnaround times, "Late" results and the order of the samples stay the same
--   - client, analyst, test, product and laboratory are not touched, so all
--     data rules stay valid (analyst qualified for the test, analyst <> client,
--     analysis in the analyst's laboratory)
--   - due_date is a generated column and is recalculated automatically
--
-- The script can be run more than once: when the newest sample is already
-- from today, the shift is 0 days and nothing happens.
-- =====================================================

use database_task;

-- MySQL Workbench blocks UPDATE statements without a key in the WHERE clause
-- ("safe update mode"). This switches it off for this session only.
set sql_safe_updates = 0;

-- ---------- before: overview ----------
select count(*)                                    as samples,
       max(creation_date)                          as newest_sample,
       sum(analysed = 0 and due_date >= curdate()) as open_samples,
       sum(analysed = 0 and due_date <  curdate()) as overdue_samples
from sample;

start transaction;

-- number of days between the newest sample and today
set @shift = (select datediff(curdate(), max(creation_date)) from sample);
select @shift as days_shifted;

-- move creation and result dates by the same number of days
-- (result_date is NULL for open samples, NULL + interval stays NULL)
update sample
set creation_date = creation_date + interval @shift day,
    result_date   = result_date   + interval @shift day;

-- a result can not be in the future: results that would now be after today
-- are set to today (affects at most the results of the last day)
update sample
set result_date = curdate()
where result_date > curdate();

commit;

-- ---------- after: check ----------
select count(*)                                    as samples,
       min(creation_date)                          as oldest_sample,
       max(creation_date)                          as newest_sample,
       max(result_date)                            as newest_result,
       sum(analysed = 0 and due_date >= curdate()) as open_samples,
       sum(analysed = 0 and due_date <  curdate()) as overdue_samples
from sample;

-- must return 0 rows: analysed samples whose qualification had already expired
select s.sample_id, s.result_date, aq.valid_until
from sample as s
join analyst_qualification as aq
  on aq.analyst_id = s.analyst_id and aq.test_id = s.test_id
where s.analysed = 1 and aq.valid_until < s.result_date;

set sql_safe_updates = 1;
