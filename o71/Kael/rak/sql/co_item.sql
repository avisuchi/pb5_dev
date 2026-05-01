
create table min.df_item_co
( 
  item_co_ix  number(18,0) constraint df_item_co_PK primary key,
  item_ix     number(18,0)  not null constraint df_item_co_f1
                             references df_item( item_ix ),  
  co_ix        number(18,0)  not null constraint df_item_co_f2
					references df_co(co_ix),  
  max_st_level number(18,3),
  min_st_level number(18,3),
  rod_level    number(18,3),
  eco_ord_qnty number(18,3),
  unique (co_ix,item_ix)
)
/
grant all on min.df_item_co to min_user;
/