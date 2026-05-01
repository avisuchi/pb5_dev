alter table min.df_qlty add(qlty_cessoned numeric(10,2));
alter table min.tr_inv_detl add(cessoned_value numeric(10,2));
update min.tr_inv_detl
set cessoned_value = 0
where cessoned_value is null ;

update min.df_qlty
set qlty_cessoned = 0
where qlty_cessoned is null ;

commit ;
