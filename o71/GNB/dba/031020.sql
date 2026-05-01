alter table df_gnb_chas add
(cust_ix number(18,0) 
		constraint df_gnb_chas_F4
		references df_gnb_cust( cust_ix ));