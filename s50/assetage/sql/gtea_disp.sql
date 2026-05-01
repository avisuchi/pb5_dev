select	asd.asset_ix,		
			asd.gen_dt,	
			asd.depr_amt,
			asd.depr_detl_ix,	
			asd.disposal_ix,
			ads.ref_dt,	
			ads.disposal_ix,	
			ads.dep_upto_dt					
			
from		min.df_asset_disposal		ads,	
			min.tr_asset_depr_detl		asd	

where		asd.asset_ix = ads.asset_ix	
and		asd.gen_dt >= ads.ref_dt	
and		asd.depr_amt > 0
	
;