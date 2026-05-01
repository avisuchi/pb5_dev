select	(cn.cons_no) as cons_no,	
			(cn.cons_dt) as cons_dt,	
			(cn.consignor_name) as consignor,	
			(cn.consignee_name) as consignee,	
			(cn.consignee_name) as consignee,	
			(cn.pkt_nos) as pkt_nos,	
			(cn.pkg_method) as pkg_method,	
			(cn.pkt_contain) as pkt_contain,	
			(cn.paid_amt) as paid_amt,	
			(cn.to_pay_amt) as to_pay_amt,	
			(cn.to_bill_amt) as to_bill_amt,	
			(cn.tot_wgt) as tot_wgt,	
			(cn.wgt_uom) as wgt_uom,	
			(md.manifest_no) as manifest_no,	
			(md.manifest_dt) as manifest_dt,	
			(vh.veh_title) as veh,	
			(dy.dely_dt) as dely_dt,	
			(dy.paid_on_dely) as paid_on_dely,	
			(dy.rebate_amt) as rebate_amt,	
			(dy.claim_amt) as claim_amt,	
			(dy.rebate_reason) as rebate_reason,	
			(dy.claim_reason) as claim_reason,	
			(fc.city_title) as fr_city,	
			(tc.city_title) as tr_city,	
			(cn.cons_ix) as cons_ix	
			
from		min.df_city		fc,	
			min.df_city		tc,	
			min.tr_cons		cn		
			left outer join	min.tr_dely					dy	on	cn.cons_ix = dy.cons_ix		
			left outer join	min.tr_manifest_detl		md	on	cn.cons_ix = md.cons_ix		
			left outer join	min.df_veh					vh	on	md.veh_ix = vh.veh_ix		

where		(cn.fr_city_ix = fc.city_ix)	
and		(cn.to_city_ix = tc.city_ix)	
			
;

