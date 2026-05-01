//select	fh.min_mid				
//from		min.tr_fa			fh,
//			min.tr_fa_detl		fd,
//			min.df_ac			ac				
//where		fh.fa_ix = fd.fa_ix		
//and		fd.ac_ix = ac.ac_ix		
//and		ac.ac_ix = 504000000018			
//group by	fh.min_mid						
//;

//select	sum(fd.amt)		as amt				
//from		min.tr_fa			fh,
//			min.tr_fa_detl		fd,
//			min.df_ac			ac				
//where		fh.fa_ix = fd.fa_ix		
//and		fh.min_mid = 'd_tr_fleet_bill_1'		
//and		fd.ac_ix = ac.ac_ix		
//and		fh.co_ix = 504000000005		
//and		ac.ac_ix = 504000000019		
//and		fh.fa_date <= date('2000-03-31')			
//and		exists	(	select	null			
//							from		min.tr_sup_bill		bh
//							where		bh.fa_ix = fh.fa_ix		)		
//group by	ac.ac_ix				
//;


//select	sum(fd.amt)		as amt	
//from		min.tr_fa			fh,
//			min.tr_fa_detl		fd				
//where		fh.fa_ix = fd.fa_ix		
//and		fh.co_ix = 504000000005		
//and		fd.ac_ix = 504000000018		
//and		fh.fa_date <= date('2000-03-31')			
//;


select	(bh.fa_freight_ix) as ac_ix,
			sum(bh.bill_amt)
from		min.tr_bill		bh		
where		bh.co_ix = 504000000005				
//and		bh.fa_freight_ix = 504000000019	
and		bh.docdt <= date('2000-03-31')		
group by bh.fa_freight_ix		
;
