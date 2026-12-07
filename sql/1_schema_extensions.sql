-- =====================================================
-- Step 1: schema extensions for the web assignment
-- Run ONCE as root. Running it a second time fails, because the
-- table and columns already exist (that error can be ignored).
-- =====================================================

use database_task;

-- products made by the company, linked to PubChem:
--   small molecules have a compound page  (pubchem_cid -> /compound/<cid>)
--   proteins like immunoglobulins only have a substance page (pubchem_sid -> /substance/<sid>)
create table product (
  product_id  integer auto_increment primary key,
  name        varchar(255) not null,
  pubchem_cid integer unique,
  pubchem_sid integer unique
);
-- If you already ran this file before pubchem_sid was added, run only this line instead:
-- alter table product add column pubchem_sid integer unique;

-- readable batch number and the product a sample belongs to
alter table sample
  add column batch_no   varchar(50),
  add column product_id integer,
  add foreign key (product_id) references product(product_id);

-- measured result (unit = test.lloq_unit) and the day the analysis was finished,
-- both NULL as long as the sample is not analysed
alter table sample
  add column result_value float,
  add column result_date  date;
-- If you already ran this file before these columns were added, run only the
-- "alter table sample ... result ..." statement above.

-- link to a scientific description of the test method
alter table test
  add column info_url varchar(255);
