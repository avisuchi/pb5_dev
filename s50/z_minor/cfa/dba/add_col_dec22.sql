alter table min.tr_job add(market_value numeric(12,2));
alter table min.tr_job add(Nett_wt numeric(12,4));
update  min.tr_job
set market_value = 0
where market_value is null ;
commit ;

update  min.tr_job
set Nett_wt= 0
where Nett_wt is null ;
commit ;