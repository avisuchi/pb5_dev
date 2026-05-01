alter table min.xf_inv_chal modify no_reams_per_bale numeric(6,2) ;

alter table min.xf_inv_chal add qlty_group_ix numeric(18,0) ;

alter table min.tr_cst_bill_detl  add itemcd varchar(10), 
                                  add qlty_group_ix numeric(18,0)  ;

alter table min.tr_cst_bill_detl  modify qlty_ix null ;

update min.tr_cst_bill_detl
          set itemcd = (select qlty_mill_code
                          from min.df_qlty
                         where df_qlty.qlty_ix = tr_cst_bill_detl.qlty_ix),
              qlty_group_ix = (select qlty_group_ix
                          from min.df_qlty
                         where df_qlty.qlty_ix = tr_cst_bill_detl.qlty_ix) ;

