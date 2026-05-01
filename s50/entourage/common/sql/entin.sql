alter table	min.df_item	add
(	
	rol_qnty			numeric(18,4),
	ord_qnty			numeric(18,4)												
)
;

create table min.df_godown
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50), 
	godown_ix 		numeric(18,0),
	godown_cd 		varchar(15) not null,
	godown_title 	varchar(50) not null,
	address 			varchar(50),
	primary key (godown_ix)
)
;
create unique index df_godown_I1 on min.df_godown(godown_cd)
;
create unique index df_godown_I2 on min.df_godown(godown_title)
;

alter table min.ti_itld add
(cost_ix 		numeric(18,0),
 foreign key cost_ix(cost_ix) references min.df_cost
)
;
alter table min.ti_itld add 
(godown_ix numeric(18,0));
alter table min.ti_itld add
(foreign key godown_ix(godown_ix) references min.df_godown
);

create index ti_itld_i1 on min.ti_itld( item_ix );
create index ti_itld_i2 on min.ti_itld( itld_dt );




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


