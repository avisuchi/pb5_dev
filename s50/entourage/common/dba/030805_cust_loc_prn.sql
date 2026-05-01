alter table min.df_cust add(loc_prn_yn char(1));

update min.df_cust
set loc_prn_yn = 'Y'
where loc_prn_yn is null ;

commit ;

alter table min.tr_hguest_tabk add(prvs_book_stat char(2));

update  min.tr_hguest_tabk
set prvs_book_stat = book_stat
where prvs_book_stat is null ;

commit ;