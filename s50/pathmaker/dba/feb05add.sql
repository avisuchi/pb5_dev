alter table min.tr_issue add(cr_ac_ix numeric(18,0));
alter table min.tr_issue add foreign key ac_ix_f2(cr_ac_ix) references min.df_ac(ac_ix);

alter table min.tr_issue add(fa_ix numeric(18,0));
alter table min.tr_issue add foreign key fa_ix_f1(fa_ix) references min.tr_fa(fa_ix);

