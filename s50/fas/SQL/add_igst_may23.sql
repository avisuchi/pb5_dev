alter table min.tr_cons add(tisco_igst_amt numeric(12,2));
update  min.tr_cons set tisco_igst_amt = 0 where tisco_igst_amt is null ;
commit;