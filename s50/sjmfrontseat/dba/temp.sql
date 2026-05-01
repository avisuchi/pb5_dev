select 	s.salsex_title,
			mc.visit_date,
			mc.mcust_name as cust_name,
			mc.mcust_address as cust_address,
			mc.phone_no as phone_no,
			mc.direct_no as direct_no,
			mc.mcust_ix,
			f.finc_title,
			mc.appl_detl as segment,
			mc.call_type ,
			p.prospect_title as prospect,
			mc.discussion  as discussion,
			fleet.existing_fleet as existing_fleet,
			reqr.requirement as requirement
			
from		min.tr_mcust mc
			left outer join			
			(select mcust_ix,
					  substr(list(string(char(13),char(10),mf.fleet_mf_cd||' '||mo.model_title||' '||fd.qnty)),3) as existing_fleet
			from 	  min.tr_mcust_fleet fd,
					  min.df_fleet_mf mf,
					  min.df_gnb_model mo
			where   fd.fleet_mf_ix = mf.fleet_mf_ix and
					  fd.model_ix = mo.model_ix and
					  fd.reqd_yn = 'N'
			group  by mcust_ix
			) as fleet on mc.mcust_ix = fleet.mcust_ix 
			left outer join 
			(select mcust_ix,
					  substr(list(string(char(13),char(10),mo.model_title||' '||fd.qnty)),3) as requirement
			from 	  min.tr_mcust_fleet fd,
					  min.df_fleet_mf mf,
					  min.df_gnb_model mo
			where   fd.fleet_mf_ix = mf.fleet_mf_ix and
					  fd.model_ix = mo.model_ix and
					  fd.reqd_yn = 'Y'
			group  by mcust_ix
			) as reqr on mc.mcust_ix = reqr.mcust_ix 
			left outer join 
			min.df_gnb_finc f on mc.finc_ix = f.finc_ix,
			min.df_gnb_salsex s,
			min.df_prospect p

where    mc.salsex_ix = s.salsex_ix and
			mc.prospect_ix = p.prospect_ix
			
order by 1,2,3 ;