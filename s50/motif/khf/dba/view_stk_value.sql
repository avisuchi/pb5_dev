drop view min.vdf_item_rt ;
create view min.vdf_item_rt
as
select rt.base_ix base_ix,
		 (isnull(rtd.rate_1,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_1,0)) rt1,
		 (isnull(rtd.rate_2,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_2,0))rt2,
		 (isnull(rtd.rate_3,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_3,0))rt3,
		 (isnull(rtd.rate_4,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_4,0))rt4,
		 (isnull(rtd.rate_5,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_5,0))rt5,
		 (isnull(rtd.rate_6,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_6,0))rt6,
		 (isnull(rtd.rate_7,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_7,0))rt7,
		 (isnull(rtd.rate_8,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_8,0))rt8,
		 (isnull(rtd.rate_9,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_9,0))rt9,
		 (isnull(rtd.rate_10,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_10,0))rt10,
		 (isnull(rtd.rate_11,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_11,0))rt11,
		 (isnull(rtd.rate_12,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_12,0))rt12,
		 (isnull(rtd.rate_13,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_13,0))rt13,
		 (isnull(rtd.rate_14,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_14,0))rt14,
		 (isnull(rtd.rate_15,0)- isnull(rt.disc_1,0))-((isnull(rt.disc_2,0)/100)*isnull(rtd.rate_15,0))rt15,
       isnull(rt.disc_2,0)rtd_2,
       isnull(rt.disc_3,0)rtd_3,
		 (rt.rtlist_ix)rtlist_ix
from min.df_rate_detl rtd,min.df_rate rt
where  rtd.rate_ix = rt.rate_ix and
		 rt.from_dt = (select max(rt1.from_dt) 
	  						from 	  min.df_rate_detl rtd1,min.df_rate rt1
	  						where   rtd1.rate_ix = rt1.rate_ix and
									  rt1.base_ix = rt.base_ix and 	
									  rt.rtlist_ix = rt1.rtlist_ix	and 
							  		  rt1.from_dt <= '2020-01-01');
grant all on min.vdf_item_rt to min_user ;

