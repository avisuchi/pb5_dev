alter table min.tr_drnt add(st_ix numeric (18,0),
foreign key ( st_ix ) references min.df_st( st_ix ));

alter table min.tr_drnt add(st_ac_ix numeric (18,0),
foreign key ( st_ac_ix) references min.df_ac( ac_ix ));


alter table min.tr_drnt add(st_amt numeric (10,2));
alter table min.tr_drnt add(net_amt numeric (10,2));
alter table min.tr_drnt add(st_sc_amt numeric (10,2));

alter table min.tr_drnt add(st_sc_ac_ix numeric (18,0),
foreign key ( st_sc_ac_ix) references min.df_ac( ac_ix ));
