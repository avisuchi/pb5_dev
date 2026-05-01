// //  MT : Transaction Tables For Invoicing & Inventory  // //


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



//Item Type Info.		

drop table	min.df_item_ty	;

create table	min.df_item_ty	
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	item_ty_ix		numeric(18,0)	not null									,
	item_ty_cd		varchar(15)													,
	item_ty_title	varchar(50)													,
	notes				varchar(500)												,	
	primary key	(item_ty_ix)		
);

grant all on	min.df_item_ty	to	 min_user	;	



//Invoice Details

drop table	min.tr_inv	;

create table	min.tr_inv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inv_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	inv_no				varchar(20)												,
	inv_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	tot_qnty				numeric(12,4)											,
	stax_ix				numeric(18,0)											,
	tot_gross_amt		numeric(12,2)											,
	stax_rate			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	tot_disc_amt		numeric(12,2)											,
	adj_desc				varchar(50)												,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	tot_net_amt			numeric(12,2)											,
	pb_ix					numeric(18,0)											,
	dr_ac_ix				numeric(18,0)	not null								,
	cr_ac_ix				numeric(18,0)											,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	godown_ix			numeric(18,0)											,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	primary key (inv_ix)															,
	foreign key inv_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key inv_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,			
	foreign key inv_dr_ac_fk (dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key inv_cr_ac_fk (cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key inv_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key inv_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
);

grant all on min.tr_inv to min_user		;	

create unique index 	invno_acyr_co_ix		
	on	min.tr_inv	( inv_no, acyear_ix, co_ix )	;


drop table	min.tr_inv_detl	;

create table	min.tr_inv_detl					
(	
	inv_detl_ix			numeric(18,0)	not null								,
	inv_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)											,
	item_ty_ix			numeric(18,0)											,
	item_desc			varchar(2000)											,	
	item_uom				varchar(20)												,	
	item_nos				numeric(5,0)											,
	avg_qnty				numeric(12,4)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	gross_amt			numeric(12,2)											,
	disc_rate			numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(500)											,
	itld_ix				numeric(18,0)											, 
	primary key (inv_detl_ix)													,		
	foreign key invd_master_fk (inv_ix)	references min.tr_inv (inv_ix)	,	
	foreign key invd_item_fk (item_ix)	references min.df_item (item_ix)	,		
	foreign key invd_item_ty_fk (item_ty_ix)	references min.df_item_ty (item_ty_ix)		
);

grant all on min.tr_inv_detl to min_user		;	



//Purchase Details

drop table min.tr_purch ;

create table min.tr_purch
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	purch_ix				numeric(18,0)	not null								,
	docno					varchar(20)												,
	docdt					date														,
	co_ix					numeric(18,0)											,
	tot_qnty				numeric(12,4)											,
	gross_amt			numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narration			varchar(2000)											,
	godown_ix			numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	ac_ix					numeric(18,0)	not null								,
	stk_ac_ix			numeric(18,0)											,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	ac_docno				varchar(20)												,
	ac_docdt				date														,
	primary key (purch_ix) 														,	
	foreign key ph_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key ph_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,	
	foreign key ph_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,	
	foreign key ph_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
 );

grant all on min.tr_purch to min_user	;


drop table min.tr_purch_detl ;

create table min.tr_purch_detl
(
	purch_detl_ix		numeric(18,0)	not null								,
	purch_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)											,
	item_ty_ix			numeric(18,0)											,
	item_desc			varchar(2000)											,	
	item_uom				varchar(20)												,	
	item_nos				numeric(5,0)											,
	avg_qnty				numeric(12,4)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	gross_amt			numeric(12,2)											,
	disc_rate			numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(500)											,
	itld_ix				numeric(18,0)											, 
	primary key (purch_detl_ix) 												,	
	foreign key purch_master_fk (purch_ix)	references min.tr_purch (purch_ix)	,	
	foreign key pd_item_fk (item_ix)	references min.df_item (item_ix)				,			
	foreign key pd_item_ty_fk (item_ty_ix)	references min.df_item_ty (item_ty_ix)		
);

grant all on min.tr_purch_detl to min_user	;



//
//================================================================
//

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


CREATE UNIQUE INDEX "orig_adj_id"
        ON "min"."tr_fa_detl"
        ("orig_adj_id" );
//
//================================================================
//


