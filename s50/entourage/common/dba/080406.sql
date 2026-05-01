alter table min.df_cust add(tabk_rt numeric(12,2),
			    taxes_rt numeric(12,2),
			    rate_type char(1),	
     			 tabk_rt_1 numeric(12,2),
			 taxes_rt_1 numeric(12,2),
			rate_type_1 char(1),
			 tabk_rt_2 numeric(12,2),
		    taxes_rt_2 numeric(12,2),
		rate_type_2 char(1),
		 tabk_rt_3 numeric(12,2),
		   taxes_rt_3 numeric(12,2),
		rate_type_3 char(1));
alter table min.tr_hguest_tabk add(rate_type char(1));

