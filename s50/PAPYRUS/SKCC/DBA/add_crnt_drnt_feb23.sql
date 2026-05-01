alter table min.tr_drnt add (ro_amt numeric (8,2));
alter table min.tr_crnt add (ro_amt numeric (8,2));
update  min.tr_drnt set ro_amt = 0 where ro_amt is null ;
update  min.tr_crnt set ro_amt = 0 where ro_amt is null ;
commit;
alter table  min.tr_drnt modify ro_amt numeric (8,2) not null;
alter table  min.tr_crnt modify ro_amt numeric (8,2) not null;