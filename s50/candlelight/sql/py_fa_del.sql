//delete from min.tr_fa_detl
//from	min.tr_fa,
//		min.tr_fa_detl
//where min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix 
//and	min.tr_fa.min_mid = 'd_ti_py_pay_1'
//;
//
//commit ;
//
//delete from min.tr_fa
//where	min.tr_fa.min_mid = 'd_ti_py_pay_1'
//;
//
//commit ;


//select 	fh.fa_ix,
//			max( fh.fa_date ),
//			max( fh.ref_no ),
//			max( fh.min_mid ),
//			sum( fd.amt )
//from 		min.tr_fa fh,
//			min.tr_fa_detl fd
//where		fh.fa_ix = fd.fa_ix
//group by	fh.fa_ix
//having 	sum( fd.amt ) <> 0 
//;

