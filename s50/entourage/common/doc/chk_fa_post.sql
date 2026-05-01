// this sql is used to detect errors in fa posting from tr_chrg
// it assumes:
// 1. all postings from tr_chrg are day_summary
// 2. no day_summary postings exist from any other source

// determining the date on which difference exists is known

select fa.fa_date, sum( fd.amt )
	from min.tr_fa fa, min.tr_fa_detl fd
	where fa.fa_ix = fd.fa_ix
	group by fa.fa_date
	having sum( amt ) <> 0;

// the date should be used to replace the date hard-coded below (3 places)

select max(col_ac_ix), max( ac_title ), sum( chrg_amt * (if cc.drcr = 'D' then 1 else -1 endif))
from min.tr_chrg ch, min.tr_chrg_col cc, min.df_ac ac
where chrg_dt = '2003-09-04'
and ch.chrg_ix = cc.chrg_ix
and cc.col_ac_ix = ac.ac_ix
and ch.void_flg = 'N'
group by cc.col_ac_ix
union all
select max( hguest_ac_ix ), max( ac_title ) , sum( setl_chrg_amt * (if drcr = 'D' then 1 else -1 endif))
from min.tr_chrg ch, min.df_ac ac
where chrg_dt = '2003-09-04'
and ch.hguest_ac_ix = ac.ac_ix
and ch.void_flg = 'N'
group by ch.hguest_ac_ix
order by 2
;


select max( fd.fa_detl_ix), max(fd.ac_ix), max(ac_title), sum( amt )
from min.tr_fa fa, min.tr_fa_detl fd, min.df_ac ac
where fa.fa_ix = fd.fa_ix
and fd.ac_ix = ac.ac_ix
and fa.fa_date = '2003-09-04'
and fa.min_mid = 'day_summary'
group by fd.ac_ix, fa.min_mid
order by 3
;

// after viewing the two outputs the appropriate tr_fa_detl record should be corrected
