
select distinct a.fa_ix from min.tr_fa a,min.tr_fa_detl b,min.df_ac c,
(select a.fa_ix from min.tr_fa a,min.tr_fa_detl b
where b.ac_ix = 526000008117
and a.min_mid = 'd_tr_fa_1'
and b.drcr ='D'
and a.fa_ix = b.fa_ix)f
where  a.fa_ix = b.fa_ix
and c.ac_ix = b.ac_ix
and f.fa_ix = a.fa_ix
and c.ac_type <> 'B';