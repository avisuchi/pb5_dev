// //  Travel : SQL's for Financial Accounting  // //

//	//	Latest Updation On : 19th September 2003		//	//



//Document Info.

drop table	min.df_doc	;

create table	min.df_doc
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	doc_ix					numeric(18,0)	not null								,
	doc_cd					varchar(15)												,
	doc_title				varchar(50)												,
	notes						varchar(500)											,
	primary key	(doc_ix)	
);

grant all on min.df_doc to min_user		;



//Account List Info.

drop table	min.df_ac_list		;

create table	min.df_ac_list						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	ac_list_ix			numeric(18,0)	not null								,
	list_name			varchar(50) 	not null								,
	ac_ix					numeric(18,0)	not null								,
	notes					varchar(500)											,
	primary key (ac_list_ix)		
);
 
grant all on min.df_ac_list	to min_user		;	

create unique index	list_ac	
on	min.df_ac_list	(list_name,	ac_ix);



//Voucher Entry (with Annex.)

drop table  min.tr_fa ;	

create table min.tr_fa
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	fa_ix						numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	pb_ix						numeric(18,0)											,
	ref_no					varchar(20)												,
	fa_date					date														,
	narration				varchar(2000)											,
	notes						varchar(500)											,
	trip_ix					numeric(18,0)											,
	veh_ix					numeric(18,0)											,
	primary key (fa_ix)																,
	foreign key fh_co_ix_fk (co_ix) references min.df_co (co_ix)		,
	foreign key fh_pb_ix_fk (pb_ix) references min.df_pb (pb_ix)		,	
	foreign key fh_veh_ix_fk (veh_ix) references min.df_veh (veh_ix)	,	
	foreign key fh_trip_ix_fk (trip_ix) references min.tr_trip (trip_ix)		,	
	foreign key fh_acyr_ix_fk (acyear_ix) references min.df_acyear (acyear_ix)		
);

grant all on min.tr_fa to min_user		;


drop table  min.tr_fa_detl ;	

create table min.tr_fa_detl
(
	fa_detl_ix				numeric(18,0)	not null								,
	fa_ix						numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	ac_ix						numeric(18,0)											,
	drcr						varchar(1)												,
	amt						numeric(15,2)											,
	narration				varchar(2000) 											,
	notes						varchar(500)											,
	cq_no						varchar(20)												,
	cq_clg_dt				date														,
	cost_ix					numeric(18,0)											,
	adj_id					numeric(18,0)											,
	orig_adj_id				numeric(18,0)											,
	print_summary			varchar(10) 											,
	fa_date					date														,			
	ref_no					varchar(30)												,
	co_ix						numeric(18,0)											,
	pb_ix						numeric(18,0)											,
	acyear_ix				numeric(18,0)											,
	trip_ix					numeric(18,0)											,
	veh_ix					numeric(18,0)											,
	inex_ix					numeric(18,0)											,
	primary key (fa_detl_ix)														,	
	foreign key fd1_fa_ix_fk (fa_ix) references min.tr_fa (fa_ix)		,
	foreign key fd1_ac_ix_fk (ac_ix) references min.df_ac (ac_ix)		,
	foreign key fd1_cost_ix_fk (cost_ix) references min.df_cost (cost_ix)	,	
	foreign key fd1_inex_ix_fk (inex_ix) references min.df_inex (inex_ix)	
);

grant all on min.tr_fa_detl to min_user		;


drop table  min.tr_fa_item ;
 
create table min.tr_fa_item
(
	fa_item_ix				numeric(18,0)	not null								,
	fa_ix						numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	value						numeric(12,2)											,
	part_no					varchar(20)												,
	narration				varchar(200)											,
	rcpt_issu 				varchar(1)												,
	rate						numeric(12,2)											,
	gross_value				numeric(12,2)											,
	oth_chrg					numeric(12,2)											,
	net_value				numeric(12,2)											,
	godown_ix				numeric(18,0)											, 
	itld_ix					numeric(18,0)											,   
	primary key (fa_item_ix)														,	
	foreign key fd2_fa_ix_fk (fa_ix) references min.tr_fa (fa_ix)		,
	foreign key fd2_item_ix_fk (item_ix) references min.df_item (item_ix)	,	
	foreign key fd2_god_ix_fk (godown_ix) references min.df_godown (godown_ix)		
);

grant all on min.tr_fa_item to min_user		;


drop table  min.tr_fa_doc ;

create table	min.tr_fa_doc	
(
	fa_doc_ix				numeric(18,0)	not null								,
	fa_ix						numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	doc_ix					numeric(18,0)											,
	renewed_upto			date														,
	veh_ix					numeric(18,0)											,
	amt						numeric(12,2)											,
	notes						varchar(200)											,
	primary key (fa_doc_ix)															,	
	foreign key fd3_fa_ix_fk (fa_ix) references min.tr_fa (fa_ix)		,	
	foreign key fd3_doc_ix_fk (doc_ix) references min.df_doc (doc_ix)	,	
	foreign key fd3_veh_ix_fk (veh_ix) references min.df_veh (veh_ix)	
);

grant all on min.tr_fa_doc to min_user		;



//Temporary Table For Trial Balance

drop table min.tmp_trial	;	

create table min.tmp_trial
(	
	session_id			numeric(18,0)	,
	co_ix					numeric(18,0)	,
	ac_ix					numeric(18,0)	,
	net_amt				numeric(12,2)
);

grant all on min.tmp_trial to min_user	;

