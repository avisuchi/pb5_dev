//select mcust_ix,
//		 substr(list(string(char(13),char(10),mf.fleet_mf_cd||' '||mo.model_title||' '||fd.qnty)),3) as row_1
//from 	 min.tr_mcust_fleet fd,
//	    min.df_fleet_mf mf,
//	    min.df_gnb_model mo
//where  fd.fleet_mf_ix = mf.fleet_mf_ix and
//		 fd.model_ix = mo.model_ix and
//		 fd.reqd_yn = 'Y'
//
//group  by mcust_ix
//order by row_1 ;
select mc.mcust_name ,mc.visit_date, flt.existing_fleet, reqr.requirement
from min.tr_mcust mc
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
			) as reqr on mc.mcust_ix = reqr.mcust_ix,
			(select mcust_ix,
			 substr(list(string(char(13),char(10),mf.fleet_mf_cd||' '||mo.model_title||' '||fd.qnty)),3) as existing_fleet
			 //mc.mcust_name
			from 	 min.tr_mcust_fleet fd,
					 min.df_fleet_mf mf,
					 min.df_gnb_model mo
					 
			where  fd.fleet_mf_ix = mf.fleet_mf_ix and
					 fd.model_ix = mo.model_ix and
					 fd.reqd_yn = 'N'
			group  by fd.mcust_ix) as flt
			
where mc.mcust_ix = flt.mcust_ix 
		 ;
			