alter table min.tr_chal_inv_detl add( "size1" numeric(6,2) ,
                                      "size2" numeric(6,2) ) ;

update  min.tr_chal_inv_detl i, min.df_qlty q
   set i.size1 = q.size1, i.size2 = q.size2
 WHERE ( i.qlty_ix = q.qlty_ix )   ;
commit ;
