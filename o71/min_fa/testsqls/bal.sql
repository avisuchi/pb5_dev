select df_ac.ac_ix,
       op_bal.amt op_bal,
       cr_amt.amt cr_amt,
       dr_amt.amt dr_amt
  from df_ac,
    ( select ac_ix ac_ix,
             sum( amt ) amt
        from tr_fa, tr_fa_detl
       where amt <> 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date < nvl( '01-may-97', tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( null, tr_fa.co_ix )
       group by ac_ix
      having sum( amt ) <> 0 ) op_bal,
    ( select ac_ix ac_ix,
             sum( amt ) amt
        from tr_fa, tr_fa_detl
       where amt < 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date >= nvl( '01-may-97', tr_fa.fa_date ) and
             tr_fa.fa_date <= nvl( null, tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( null, tr_fa.co_ix )
       group by ac_ix ) cr_amt,
    ( select ac_ix ac_ix,
             sum( amt ) amt
        from tr_fa, tr_fa_detl
       where amt > 0 and
             tr_fa.fa_ix = tr_fa_detl.fa_ix and
             tr_fa.fa_date >= nvl( '01-may-97', tr_fa.fa_date ) and
             tr_fa.fa_date <= nvl( null, tr_fa.fa_date ) and
             tr_fa.co_ix = nvl( null, tr_fa.co_ix )
       group by ac_ix ) dr_amt
where df_ac.ac_ix = op_bal.ac_ix(+) and
      df_ac.ac_ix = cr_amt.ac_ix(+) and
      df_ac.ac_ix = dr_amt.ac_ix(+) 
