alter table min.tr_crnt add(st_ix numeric (18,0),
foreign key ( st_ix ) references min.df_st( st_ix ));

alter table min.tr_crnt add(st_ac_ix numeric (18,0),
foreign key ( st_ac_ix) references min.df_ac( ac_ix ));


alter table min.tr_crnt add(st_amt numeric (10,2));
alter table min.tr_crnt add(net_amt numeric (10,2));
alter table min.tr_crnt add(st_sc_amt numeric (10,2));

alter table min.tr_crnt add(st_sc_ac_ix numeric (18,0),
foreign key ( st_sc_ac_ix) references min.df_ac( ac_ix ));

update min.tr_crnt
set st_amt = 0,net_amt =amt ,st_sc_amt =0
where (net_amt is null or net_amt = 0)  ;
commit ;  

alter table min.df_qlty add(min_stk_qnty numeric (10,2));
UPDATE min.df_qlty 
SET min_stk_qnty = 0
WHERE min_stk_qnty IS NULL ;
COMMIT ;


update "min"."tr_crnt"
set min_mid = 'w_crnt_entry'
;

update "min"."tr_drnt"
set min_mid = 'w_drnt_entry'
;

commit ;


