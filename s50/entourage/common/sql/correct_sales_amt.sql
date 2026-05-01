update 
//select * from 	
			min.tr_chrg,
			min.tr_chrg_col 
	set tr_chrg.sales_amt = 
		(select sum(c2.chrg_amt * (if c2.drcr = 'D' then 1 else -1 endif))
					from	min.tr_chrg_col c2
					where c2.chrg_ix = tr_chrg.chrg_ix
					  and c2.col_ac_ix = tr_chrg_col.col_ac_ix)
	where tr_chrg.chrg_ix = tr_chrg_col.chrg_ix
	  and tr_chrg_col.slno = 1
	  and tr_chrg.sales_amt is null;
	
commit ;
