

////TI_ITLD
//
//drop table	min.ti_itld	;
//
//create table	min.ti_itld		
//(	
//	min_uid			varchar(50)		not null		default current user	,
//	min_mid			varchar(50)													,
//	min_stat			varchar(50)													,
//	itld_ix			numeric(18,0)	not null									,
//	site_ix			numeric(18,0)												,
//	co_ix				numeric(18,0)	not null									,
//	pb_ix				numeric(18,0)												,
//	itld_dt			date				not null									,
//	item_ix			numeric(18,0)	not null									,
//   ref_no			varchar(50)													,
//	ref_ix			numeric(18,0)												,
//	qnty				numeric(18,4)	not null									,
//	rate				numeric(18,2)	not null									,
//   value				numeric(18,2)	not null									,
//	inv_rate			numeric(18,2)												,
//   inv_value		numeric(18,2)												,
//	narration		varchar(500)												,
//   cost_ix       	numeric(18,0)		   									,
//	godown_ix	   numeric(18,0)                                   , 	 
//	primary key	(itld_ix)														,
//	foreign key	site (site_ix)	references	min.df_site	(site_ix)	,		
//	foreign key	co (co_ix)	references	min.df_co	(co_ix)			,		
//	foreign key	item (item_ix)	references	min.df_item	(item_ix)	,		
//	foreign key	cost_ix (cost_ix)	references	min.df_cost	(cost_ix)	,		
//	foreign key	godown_ix (godown_ix)	references	min.df_godown	(godown_ix)			
//);
//
//grant all on	min.ti_itld	to	 min_user	;



//TI_ITSTK

drop table	min.ti_itstk	;

create table	min.ti_itstk		
(	
	min_stat			varchar(50)													,
	itstk_ix			numeric(18,0)	not null									,
	site_ix			numeric(18,0)												,
	co_ix				numeric(18,0)	not null									,
	item_ix			numeric(18,0)	not null									,
	qnty				numeric(18,4)	not null									,
   cost_ix       	numeric(18,0)		   									,
	godown_ix	   numeric(18,0)                                   , 	 
	primary key	(itstk_ix)														,
	foreign key	itstk_site (site_ix)	references	min.df_site	(site_ix)	,		
	foreign key	itstk_co (co_ix)	references	min.df_co	(co_ix)			,		
	foreign key	itstk_item (item_ix)	references	min.df_item	(item_ix)	,		
	foreign key	itstk_cost (cost_ix)	references	min.df_cost	(cost_ix)	,		
	foreign key	itstk_godown (godown_ix)	references	min.df_godown	(godown_ix)			
);

grant all on	min.ti_itstk	to	 min_user	;


