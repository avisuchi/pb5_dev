//	//	12th Jul 2001


//Dealer Bill Details 

drop table	min.tr_dlrbill ;

create table min.tr_dlrbill 
(
	min_uid 				varchar(50)		not null	default current user	,           
	min_mid 				varchar(50)												,           
	min_stat 			varchar(50)												,           
	dlrbill_ix 			numeric(18,0)	not null								,           
	dlrbill_no 			varchar(50)												,           
	dlrbill_dt 			date														,           
	co_ix 				numeric(18,0)	not null								,           
	agrmnt_ix			numeric(18,0)											,
	cust_ix 				numeric(18,0)											,           
	dlr_cust_ix 		numeric(18,0)											,           
	asset_amt			numeric(12,2)											,
	mr_no		 			varchar(50)												,           
	mr_dt		 			date														,           
	short_supply		varchar(2000)											,           
	incentive_amt		numeric(12,2)											,
	delivery_dt			date														,           
	remarks     		varchar(2000)											,
	notes     			varchar(500)											,
	primary key (dlrbill_ix)													,		
	foreign key dlr_co_ix (co_ix)	references min.df_co (co_ix)		,		
	foreign key dlr_agrmnt_ix (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,			
	foreign key dlr_cust_ix (cust_ix)	references min.df_cust (cust_ix)				,		
	foreign key dlr_dlrcust_ix (dlr_cust_ix)	references min.df_cust (cust_ix)		
);	

grant all on min.tr_dlrbill to min_user		;	



//10th july 2001

alter table	min.df_fd						
add	
(	
	form_15h_req			varchar(1)		,			
	form_15h_rcpt_dt		date				
);		

update	min.df_fd		
set		form_15h_req = 'N'	
;	

commit ;	
