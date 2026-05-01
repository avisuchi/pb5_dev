

//Godown Info.

drop table	min.df_godown	;

create table	min.df_godown	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	godown_ix		numeric(18,0)	not null									,
	godown_cd		varchar(15)													,
	godown_title	varchar(50)		not null									,
	address			varchar(200)												,
	notes				varchar(500)												,
	primary key	(godown_ix)		
);
 
grant all on	min.df_godown	to	 min_user	;

create unique index	gd_cd	
	on	min.df_godown (godown_cd)	;

create unique index	gd_title	
	on	min.df_godown (godown_title)	;		



//Inventory Item Info.

drop table	min.df_item	;

create table	min.df_item	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	item_ix			numeric(18,0)	not null									,
	item_cd			varchar(15)													,
	item_title		varchar(50)		not null									,
	item_uom			varchar(10)													,
	item_type		varchar(10)													,
	min_qnty			numeric(18,4)												,
	max_qnty			numeric(18,4)												,
	rol_qnty			numeric(18,4)												,
	ord_qnty			numeric(18,4)												,
	notes				varchar(500)												,	
	primary key	(item_ix)		
);

grant all on	min.df_item	to	 min_user	;

create unique index	itemcd	
	on	min.df_item (item_cd)	;

create unique index	itemtitle
	on	min.df_item (item_title)	;		
 


//Inventory Item with Voucher Details

drop table	min.tr_fa_item	;

create table	min.tr_fa_item	
(	
	fa_item_ix		numeric(18,0)	not null									,
	fa_ix				numeric(18,0)	not null									,
	slno				numeric(18,0)												,
	item_ix			numeric(18,0)												,
	rcpt_issu		varchar(1)													,
	qnty				numeric(18,3)												,
	rate				numeric(18,2)												,
	gross_value		numeric(18,2)												,
	oth_chrg			numeric(18,2)												,
	net_value		numeric(18,2)												,
	godown_ix		numeric(18,0)												,
	itld_ix			numeric(18,0)												,
	narration		varchar(200)												,
	primary key	(fa_item_ix)													,
	foreign key	item_fk (item_ix)	references	min.df_item	(item_ix)				,		
  	foreign key godown_fk (godown_ix)	references min.df_godown (godown_ix)	,	
  	foreign key fa_fk (fa_ix)	references min.tr_fa (fa_ix)		
);

grant all on	min.tr_fa_item	to	 min_user	;



//TI_ITLD

drop table	min.ti_itld	;

create table	min.ti_itld		
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	itld_ix			numeric(18,0)	not null									,
	co_ix				numeric(18,0)	not null									,
	pb_ix				numeric(18,0)												,
	itld_dt			date				not null									,
	item_ix			numeric(18,0)	not null									,
   ref_no			varchar(50)													,
	ref_ix			numeric(18,0)												,
	qnty				numeric(18,4)	not null									,
	rate				numeric(18,2)	not null									,
   value				numeric(18,2)	not null									,
	narration		varchar(500)												,
	godown_ix	   numeric(18,0)                                   , 	 
   site_ix       	numeric(18,0)		   									,
	primary key	(itld_ix)														,
	foreign key	co (co_ix)	references	min.df_co	(co_ix)			,		
	foreign key	item (item_ix)	references	min.df_item	(item_ix)			
);

grant all on	min.ti_itld	to	 min_user	;

