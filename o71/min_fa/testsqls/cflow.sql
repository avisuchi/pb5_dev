select vdf_acgr.*,
       df_ac.ac_title,
       nvl( op_bal.amt, 0 ) op_bal,
       nvl( cr_amt.amt, 0 ) cr_amt,
       nvl( dr_amt.amt, 0 ) dr_amt
  from min.df_ac, 
       min.vdf_acgr,
    ( select tr_fa_detl.ac_ix ac_ix,
             sum( amt ) amt
        from min.tr_fa, min.tr_fa_detl, min.df_ac
       where amt <> 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date < nvl( :arg_start_date, tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( :arg_co_ix, tr_fa.co_ix ) and
             tr_fa_detl.ac_ix = df_ac.ac_ix and
             ( upper( ac_type ) in ( 'B', 'C')) 
       group by tr_fa_detl.ac_ix
      having sum( amt ) <> 0 ) op_bal,
    ( select ac_ix ac_ix,
             sum( amt ) amt
        from min.tr_fa, min.tr_fa_detl
       where amt < 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date >= nvl( :arg_start_date_1, tr_fa.fa_date ) and
             tr_fa.fa_date <= nvl( :arg_stop_date_1, tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( :arg_co_ix_1, tr_fa.co_ix ) and
             tr_fa_detl.fa_ix in
               ( select unique fa_ix
                   from min.tr_fa_detl, min.df_ac
                  where tr_fa_detl.ac_ix = df_ac.ac_ix and
                        ( upper( ac_type ) in ( 'B', 'C')) )
       group by ac_ix ) cr_amt,
    ( select ac_ix ac_ix,
             sum( amt ) amt
        from min.tr_fa, min.tr_fa_detl
       where amt > 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date <= nvl( :arg_stop_date_2, tr_fa.fa_date ) and
             tr_fa.fa_date >= nvl( :arg_start_date_2, tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( :arg_co_ix_2, tr_fa.co_ix ) and
             tr_fa_detl.fa_ix in
               ( select unique fa_ix
                   from min.tr_fa_detl, min.df_ac
                  where tr_fa_detl.ac_ix = df_ac.ac_ix and
                        ( upper( ac_type ) in ( 'B', 'C')) )
       group by ac_ix ) dr_amt
where df_ac.ac_ix = op_bal.ac_ix(+) and
      df_ac.ac_ix = cr_amt.ac_ix(+) and
      df_ac.ac_ix = dr_amt.ac_ix(+) and
      not ( op_bal.amt = 0 and cr_amt.amt = 0 and dr_amt.amt = 0 ) and
      df_ac.ac_ix = vdf_acgr.ac_ix and
      vdf_acgr.root_acgr_ix = nvl( :arg_root_acgr_ix , vdf_acgr.root_acgr_ix )
order by df_ac.ac_title
