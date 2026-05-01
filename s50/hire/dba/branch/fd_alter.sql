//	//	fd_alter.sql To Be Executed At All Branches	//	//

//	//	Latest Updation On : 19th Sep 2002



alter table	min.df_cust_fd				
add	
(	
	is_broker				varchar(3)				,
	brok_rt_12m				numeric(12,2)			,	
	brok_rt_24m				numeric(12,2)			,	
	brok_rt_36m				numeric(12,2)			,	
	brok_rt_48m				numeric(12,2)			,	
	brok_rt_60m				numeric(12,2)			,	
	tds_on_brk_basis		varchar(3)				,	
	tds_on_brk_rt			numeric(12,2)					
);		

alter table	min.df_fd				
add	
(	
	is_brk_paybl			varchar(3)				,
	int_fr_dt				date						,
	brok_rt					numeric(12,2)			,	
	brok_amt					numeric(12,2)			,	
	brk_ac_ix				numeric(18,0)			,
	broker_ac_ix			numeric(18,0)			,
	brk_tds_ac_ix			numeric(18,0)			,
	tds_on_brk_amt			numeric(12,2)			,	
	tds_on_int_basis		varchar(3)				,	
	form_15h_recvd			varchar(1)				,	
	tds_on_brk_rt			numeric(12,2)			,		
	brktds_ix				numeric(18,0)							
);		

alter table	min.df_tdsrt				
add	
(	
	exempt_upto_amt_int		numeric(12,2)		,	
	exempt_upto_amt_brk		numeric(12,2)				
);		

alter table	min.tr_pabl				
add	
(	
	tds_on_int_basis		varchar(3)				,	
	form_15h_recvd			varchar(1)				,	
	form_15h_rcpt_dt		date						
);		

alter table	min.tr_deis				
add	
(	
	tds_on_int_basis		varchar(3)				,	
	form_15h_recvd			varchar(1)				,				
	form_15h_rcpt_dt		date						
);		



//	//	Updation In Existing Tables	// //


update	min.df_cust_fd	
set		is_broker = 'N'	,
			brok_rt_12m = 0.00,	
			brok_rt_24m = 0.00,	
			brok_rt_36m = 0.00,	
			brok_rt_48m = 0.00,	
			brok_rt_60m = 0.00	
;	

commit	;


update	min.df_fd				
set		is_brk_paybl = 'N'	,	
			int_fr_dt = fd_docdt	,	
			brok_rt = 0.00			,	
			brok_amt = 0.00		,
			tds_on_brk_amt = 0.00	
;		

commit	;	


update	min.df_tdsrt	
set		exempt_upto_amt_int = 0.00	,	
			exempt_upto_amt_brk = 0.00	
;	

commit	;	


update	min.df_fd				
set		tds_on_int_basis = '1' ,	
			form_15h_recvd = 'N'	
;		

commit	;	


update	min.df_cust_fd	
set		tds_on_brk_basis = '1'	
;		

commit	;	


update	min.df_fd				
set		tds_on_brk_rt = 0		
;		

commit	;	


update	min.df_cust_fd	
set		tds_on_brk_rt = 0	
;		

commit	;	


