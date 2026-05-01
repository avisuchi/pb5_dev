// //		SQL's For Site Development		// //


drop table	min.df_equip	;

create table	min.df_equip					
(	
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	equip_ix					numeric(18,0)	not null								,
	equip_cd					varchar(20)		not null								,
	equip_title				varchar(100)											,        
 	capacity					numeric(12,2)											,     
	own_hired				varchar(3)												,
	hrs_trips				varchar(3)												,
	notes						varchar(200)											,
	primary key (equip_ix)			
);

grant all on min.df_equip to min_user		;	

alter table		min.df_equip	add unique	( equip_cd )	;	


drop table	min.tr_wkg		;

create table	min.tr_wkg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	wkg_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	doc_date				date														,
	primary key (wkg_ix)															,	
	foreign key wh_co_fk (co_ix)	references min.df_co (co_ix)	
);

grant all on min.tr_wkg	to min_user		;	


drop table	min.tr_wkg_detl		;

create table	min.tr_wkg_detl						
(	
	wkg_detl_ix			numeric(18,0)	not null								,
	wkg_ix				numeric(18,0)	not null								,
	slno					numeric(18,0)											,	
	co_ix					numeric(18,0)											,
	doc_date				date														,
	shift					varchar(3)												,
	equip_ix				numeric(18,0)											,
	fr_km					numeric(12,4)											,
	to_km					numeric(12,4)											,
	tot_km				numeric(12,2)											,
	fr_hr					numeric(12,2)											,
	to_hr					numeric(12,2)											,
	tot_hr				numeric(12,2)											,
	tot_trips			numeric(5,0)											,
	qnty					numeric(12,4)											,
	narr					varchar(500)											,	
	remarks				varchar(500)											,	
	hrs_trips			varchar(3)												,
	primary key (wkg_detl_ix)													,	
	foreign key wkg_master_fk (wkg_ix)	references min.tr_wkg (wkg_ix)	,	
	foreign key wd_co_fk (co_ix)	references min.df_co (co_ix)	,	
	foreign key wd_equip_fk (equip_ix)	references min.df_equip (equip_ix)	
);

grant all on min.tr_wkg_detl	to min_user		;	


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
	pb_ix					numeric(18,0)											,
	ac_ix					numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	fa_inv_ix			numeric(18,0)											,
	value					numeric(12,2)											,
	other_adj			numeric(12,2)											,
	bill_value			numeric(12,2)											,
	narration			varchar(2000)											,
	adj_id				numeric(18,0)											,
	godown_ix			numeric(18,0)											,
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
	value					numeric(12,2)											,
	narration			varchar(200)											,
	itld_ix				numeric(18,0)											,
	part_no				varchar(20)												,
	qnty_cft				numeric(12,2)											,
	doc_no				varchar(20)												,
	doc_dt				date														,
	primary key (purch_detl_ix) 												,	
	foreign key purch_master_fk (purch_ix)	references min.tr_purch (purch_ix)	,	
	foreign key pd_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.tr_purch_detl to min_user	;


drop table min.tr_issue ;
 
create table min.tr_issue
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	issue_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	value					numeric(12,2)											,
	narration			varchar(2000)											,
	ac_ix					numeric(18,0)											,
	godown_ix			numeric(18,0)											,
	primary key (issue_ix)														,	
	foreign key ih_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key ih_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,	
	foreign key ih_gd_fk (godown_ix)	references min.df_godown (godown_ix)	
);
 
grant all on min.tr_issue to min_user	;


drop table min.tr_issue_detl ;

create table min.tr_issue_detl
(
	issue_detl_ix		numeric(18,0)	not null								,
	issue_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)											,
	qnty					numeric(12,4)											,
	rate					numeric(12,2)											,
	value					numeric(12,2)											,
	narration			varchar(200)											,
	equip_ix				numeric(18,0)											,
	itld_ix				numeric(18,0)											,
	part_no				varchar(20)												,
	qnty_cft				numeric(12,2)											,
	primary key (issue_detl_ix)												,	
	foreign key issue_master_fk (issue_ix)	references min.tr_issue (issue_ix)	,	
	foreign key id_item_fk (item_ix)	references min.df_item (item_ix)	,	
	foreign key id_equip_fk (equip_ix)	references min.df_equip (equip_ix)		
);

grant all on min.tr_issue_detl to min_user	;

