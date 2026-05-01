

alter table	min.tr_hguest_tabk	
add	
(	
		taxes_rt				numeric(12,2)			
);		



alter table	min.df_item	
add	
(	
		stock_mnt			numeric(5,2)			
);


update	min.df_item		
set		stock_mnt = 1.00	
where		stock_mnt is null		
;	

commit	;		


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


