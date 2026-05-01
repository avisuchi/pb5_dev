alter table min.tr_purch add( entry_tax_amt numeric (10,2));


update min.tr_purch
set entry_tax_amt = 0
where entry_tax_amt is null ;
commit ;