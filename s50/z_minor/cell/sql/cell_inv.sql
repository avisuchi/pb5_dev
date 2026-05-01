// //  CELLSHOP : Transaction Tables For Invoicing & Inventory  // //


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
	idno_yn			varchar(1)													,
	primary key	(item_ix)		
);

grant all on	min.df_item	to	 min_user	;

create unique index	itemcd	
	on	min.df_item (item_cd)	;

create unique index	itemtitle
	on	min.df_item (item_title)	;		



//Invoice Details

drop table	min.tr_inv	;

create table	min.tr_inv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inv_ix				numeric(18,0)	not null								,
	doc_type				varchar(3)												,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	inv_no				varchar(20)												,
	inv_dt				date														,  
	chal_no				varchar(20)												,
	chal_dt				date														,  
	ord_no				varchar(20)												,
	ord_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	stax_ix				numeric(18,0)											,
	gross_amt			numeric(12,2)											,
	stax_rate			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	pb_ix					numeric(18,0)	not null								,
	dr_ac_ix				numeric(18,0)	not null								,
	cr_ac_ix				numeric(18,0)	not null								,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	godown_ix			numeric(18,0)											,
	primary key (inv_ix)															,
	foreign key inv_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key inv_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,			
	foreign key inv_dr_ac_fk (dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key inv_cr_ac_fk (cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key inv_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key inv_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
);

grant all on min.tr_inv to min_user		;	

create unique index 	invno_acyr_co		
	on	min.tr_inv	( inv_no, acyear_ix, co_ix )	;


drop table	min.tr_inv_detl	;

create table	min.tr_inv_detl					
(	
	inv_detl_ix			numeric(18,0)	not null								,
	inv_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)	not null								,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	itld_ix				numeric(18,0)											, 
	primary key (inv_detl_ix)													,		
	foreign key invd_master_fk (inv_ix)	references min.tr_inv (inv_ix)	,	
	foreign key invd_item_fk (item_ix)	references min.df_item (item_ix)		
);

grant all on min.tr_inv_detl to min_user		;	



//Inventory Purchase Details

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
	gross_amt			numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narration			varchar(2000)											,
	godown_ix			numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	ac_ix					numeric(18,0)											,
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
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	serial_no			varchar(50)												,
	narr					varchar(200)											,
	itld_ix				numeric(18,0)											,
	primary key (purch_detl_ix) 												,	
	foreign key purch_master_fk (purch_ix)	references min.tr_purch (purch_ix)	,	
	foreign key pd_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.tr_purch_detl to min_user	;



//Identity No. Receipts 

drop table	min.tr_idno_rcpt		;

create table min.tr_idno_rcpt 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	idno_rcpt_ix		numeric(18,0)	not null								, 
	grandparent_ix		numeric(18,0)											, 
	parent_ix			numeric(18,0)											, 
	itld_ix				numeric(18,0)											, 
	slno					numeric(5,0)											,
	rcpt_dt				date														,  
	item_ix				numeric(18,0)											,
	item_idno			varchar(50)												,
	item_idno_ext		varchar(3)												,
	qnty					numeric(12,4)											,
	notes     			varchar(500)											,
	co_ix					numeric(18,0)											,
	primary key (idno_rcpt_ix)													
);	

grant all on min.tr_idno_rcpt to min_user		;	

create index idno_rcpt_i1 on min.tr_idno_rcpt (grandparent_ix)		;
create index idno_rcpt_i2 on min.tr_idno_rcpt (parent_ix)			;
create index idno_rcpt_i3 on min.tr_idno_rcpt (itld_ix)				;
create index idno_rcpt_i4 on min.tr_idno_rcpt (rcpt_dt)				;	
create unique index idno_rcpt_i5 on min.tr_idno_rcpt (item_idno, item_idno_ext)	;



//Identity No. Issues	

drop table	min.tr_idno_issu		;

create table min.tr_idno_issu 
(
	min_uid 				varchar(50)		not null	default current user	, 
	min_mid 				varchar(50)												, 
	min_stat 			varchar(50)												, 
	idno_issu_ix		numeric(18,0)	not null								, 
	idno_rcpt_ix		numeric(18,0)											, 
	grandparent_ix		numeric(18,0)											, 
	parent_ix			numeric(18,0)											, 
	itld_ix				numeric(18,0)											, 
	slno					numeric(5,0)											,
	issu_dt				date														,  
	item_ix				numeric(18,0)											,
	qnty					numeric(12,4)											,
	notes     			varchar(500)											,
	co_ix					numeric(18,0)											,
	primary key (idno_issu_ix)													,										
	foreign key is_ir_fk (idno_rcpt_ix)	references min.tr_idno_rcpt (idno_rcpt_ix)		
);	

grant all on min.tr_idno_issu to min_user		;	

create index idno_issu_i1 on min.tr_idno_issu (grandparent_ix)		;
create index idno_issu_i2 on min.tr_idno_issu (parent_ix)			;
create index idno_issu_i3 on min.tr_idno_issu (itld_ix)				;
create index idno_issu_i4 on min.tr_idno_issu (issu_dt)				;	



//Invoice Details ( Sale On Approval )

drop table	min.tr_chal	;

create table	min.tr_chal					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	chal_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	chal_no				varchar(20)												,
	chal_dt				date														,  
	ord_no				varchar(20)												,
	ord_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	gross_amt			numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	ac_ix					numeric(18,0)											,
	godown_ix			numeric(18,0)											,
	primary key (chal_ix)														,
	foreign key ch_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key ch_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,	
	foreign key ch_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key ch_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
);

grant all on min.tr_chal to min_user		;	

create unique index 	chalno_acyr_co_ix		
	on	min.tr_chal	( chal_no, acyear_ix, co_ix )	;


drop table	min.tr_chal_detl	;

create table	min.tr_chal_detl					
(	
	chal_detl_ix		numeric(18,0)	not null								,
	chal_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	idno_rcpt_ix		numeric(18,0)											, 
	item_ix				numeric(18,0)	not null								,
	item_idno			varchar(50)												,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	item_status			varchar(3)												,
	idno_issu_ix		numeric(18,0)											, 
	primary key (chal_detl_ix)													,		
	foreign key chd_master_fk (chal_ix)	references min.tr_chal (chal_ix)	,	
	foreign key chd_item_fk (item_ix)	references min.df_item (item_ix)	,		
	foreign key chd_ir_fk (idno_rcpt_ix)	references min.tr_idno_rcpt (idno_rcpt_ix)		
);

grant all on min.tr_chal_detl to min_user		;	



//================================================================


//Credit Note Details

drop table	min.tr_crnt	;

create table	min.tr_crnt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	crnt_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	crnt_no				varchar(20)												,
	crnt_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	stax_ix				numeric(18,0)											,
	gross_amt			numeric(12,2)											,
	stax_rate			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	pb_ix					numeric(18,0)	not null								,
	dr_ac_ix				numeric(18,0)	not null								,
	cr_ac_ix				numeric(18,0)	not null								,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	godown_ix			numeric(18,0)											,
	primary key (crnt_ix)														,
	foreign key cn_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key cn_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,			
	foreign key cn_dr_ac_fk (dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key cn_cr_ac_fk (cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key cn_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key cn_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
);

grant all on min.tr_crnt to min_user		;	

create unique index 	crntno_acyr_co		
	on	min.tr_crnt	( crnt_no, acyear_ix, co_ix )	;


drop table	min.tr_crnt_detl	;

create table	min.tr_crnt_detl					
(	
	crnt_detl_ix		numeric(18,0)	not null								,
	crnt_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)	not null								,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	itld_ix				numeric(18,0)											, 
	primary key (crnt_detl_ix)													,		
	foreign key cnd_master_fk (crnt_ix)	references min.tr_crnt (crnt_ix)	,	
	foreign key cnd_item_fk (item_ix)	references min.df_item (item_ix)		
);

grant all on min.tr_crnt_detl to min_user		;	



//Debit Note Details

drop table	min.tr_drnt	;

create table	min.tr_drnt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	drnt_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)	not null								,
	acyear_ix			numeric(18,0)	not null								,
	drnt_no				varchar(20)												,
	drnt_dt				date														,  
	cust_title			varchar(100)											,
	cust_addr			varchar(200)											,
	stax_ix				numeric(18,0)											,
	gross_amt			numeric(12,2)											,
	stax_rate			numeric(12,2)											,
	stax_amt				numeric(12,2)											,
	disc_amt				numeric(12,2)											,
	adj_amt				numeric(12,2)											,
	ro_amt				numeric(12,2)											,
	net_amt				numeric(12,2)											,
	narr					varchar(2000)											,
	notes					varchar(500)											,
	pb_ix					numeric(18,0)	not null								,
	dr_ac_ix				numeric(18,0)	not null								,
	cr_ac_ix				numeric(18,0)	not null								,
	adj_id				numeric(18,0)											,
	fa_ix					numeric(18,0)											, 
	godown_ix			numeric(18,0)											,
	primary key (drnt_ix)														,
	foreign key dn_co_fk (co_ix)	references min.df_co (co_ix)		,			
	foreign key dn_pb_fk (pb_ix)	references min.df_pb (pb_ix)		,			
	foreign key dn_dr_ac_fk (dr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key dn_cr_ac_fk (cr_ac_ix)	references min.df_ac (ac_ix)	,	
	foreign key dn_acyr_fk (acyear_ix)	references min.df_acyear (acyear_ix)	,		
	foreign key dn_gd_fk (godown_ix)	references min.df_godown (godown_ix)		
);

grant all on min.tr_drnt to min_user		;	

create unique index 	drntno_acyr_co		
	on	min.tr_drnt	( drnt_no, acyear_ix, co_ix )	;


drop table	min.tr_drnt_detl	;

create table	min.tr_drnt_detl					
(	
	drnt_detl_ix		numeric(18,0)	not null								,
	drnt_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)	not null								,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	amt					numeric(12,2)											,
	narr					varchar(500)											,
	itld_ix				numeric(18,0)											, 
	primary key (drnt_detl_ix)													,		
	foreign key dnd_master_fk (drnt_ix)	references min.tr_drnt (drnt_ix)	,	
	foreign key dnd_item_fk (item_ix)	references min.df_item (item_ix)		
);

grant all on min.tr_drnt_detl to min_user		;	


//================================================================



//////Inventory Issue Details
////
////drop table min.tr_issue ;
//// 
////create table min.tr_issue
////(
////	min_uid				varchar(50)		not null	default current user	,
////	min_mid				varchar(50)												,
////	min_stat				varchar(50)												,
////	issue_ix				numeric(18,0)	not null								,
////	co_ix					numeric(18,0)											,
////	docno					varchar(20)												,
////	docdt					date														,
////	amt					numeric(12,2)											,
////	narration			varchar(2000)											,
////	stk_ac_ix			numeric(18,0)											,
////	godown_ix			numeric(18,0)											,
////	primary key (issue_ix)														,	
////	foreign key ih_co_fk (co_ix)	references min.df_co (co_ix)		,	
////	foreign key ih_gd_fk (godown_ix)	references min.df_godown (godown_ix)	
////);
//// 
////grant all on min.tr_issue to min_user	;
////
////
////drop table min.tr_issue_detl ;
////
////create table min.tr_issue_detl
////(
////	issue_detl_ix		numeric(18,0)	not null								,
////	issue_ix				numeric(18,0)	not null								,
////	slno					numeric(5,0)											,
////	item_ix				numeric(18,0)											,
////	qnty					numeric(12,4)											,
////	rate					numeric(12,2)											,
////	amt					numeric(12,2)											,
////	serial_no			varchar(50)												,
////	narr					varchar(200)											,
////	itld_ix				numeric(18,0)											,
////	primary key (issue_detl_ix)												,	
////	foreign key issue_master_fk (issue_ix)	references min.tr_issue (issue_ix)	,	
////	foreign key id_item_fk (item_ix)	references min.df_item (item_ix)		
////);
////
////grant all on min.tr_issue_detl to min_user	;

