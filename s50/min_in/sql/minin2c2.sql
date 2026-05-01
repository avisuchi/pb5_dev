


//Issues Details

drop table	min.tr_issue	;

create table	min.tr_issue	
(	
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)												,
	min_stat			varchar(50)												,
	issue_ix			numeric(18,0)	not null								,
	docno				varchar(15)												,
	docdt				date				not null								,
	co_ix				numeric(18,0) 											,
	ac_ix				numeric(18,0)  										,
	godown_ix		numeric(18,0)											,
	value				numeric(12,2) 											,
	narration		varchar(2000)											,
	primary key		(issue_ix)												,
	foreign key issu_co_ix_fk (co_ix)	references min.df_co (co_ix)	,			
	foreign key issu_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)	,			
	foreign key issu_gd_ix_fk (godown_ix)	references min.df_godown (godown_ix)	
);

grant all on min.tr_issue to min_user ;


drop table	min.tr_issue_detl	;

create table	min.tr_issue_detl
(	
	issue_detl_ix	numeric(18,0)	not null								,
	issue_ix			numeric(18,0)	not null								,
	slno				numeric(5,0)											,
	item_ix			numeric(18,0)											,
	qnty				numeric(12,4) 											,
	rate				numeric(12,4)											,
	value				numeric(12,4)											,
	narration		varchar(10)												,
	itld_ix			numeric(18,0) 											,
	serial_no		varchar(15)												,
	primary key		(issue_detl_ix)										,
	foreign key issu_ix_fk (issue_ix)	references min.tr_issue (issue_ix)	,		
	foreign key issu_item_ix_fk (item_ix)	references min.df_item (item_ix)		
);

grant all on min.tr_issue_detl to min_user ;



//Receipts Details

drop table	min.tr_rcpt	;

create table	min.tr_rcpt		
(	
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)												,
	min_stat			varchar(50) 											,
	rcpt_ix			numeric(18,0)	not null								,
	docno				varchar(15)												,
	docdt				date				not null								,
	co_ix				numeric(18,0)											,
	ac_ix				numeric(18,0)											,
	godown_ix		numeric(18,0)											,
	value				numeric(18,2)											,
	other_adj		numeric(18,2)											,
	net_value		numeric(18,2)											,
	narration		varchar(2000)											,
	primary key		(rcpt_ix)												,
	foreign key rcpt_co_ix_fk (co_ix)	references min.df_co (co_ix)	,			
	foreign key rcpt_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)	,		
	foreign key rcpt_gd_ix_fk (godown_ix)	references min.df_godown (godown_ix)	
);

grant all on min.tr_rcpt to min_user ;


drop table	min.tr_rcpt_detl	;

create table	min.tr_rcpt_detl		
(	
	rcpt_detl_ix	numeric(18,0)	not null								,
	rcpt_ix			numeric(18,0)	not null								,
	slno				numeric(5,0)											,
	item_ix 			numeric(18,0)	not null								,
	qnty 				numeric(12,4)	not null								,
	rate				numeric(12,4)											,
	value				numeric(12,4)											,
	narration		varchar(10)												,
	itld_ix			numeric(18,0)											,
	serial_no		varchar(15)												,
	primary key		(rcpt_detl_ix)											,
	foreign key rcpt_ix_fk (rcpt_ix)	references min.tr_rcpt (rcpt_ix)	,		
	foreign key rcpt_item_ix_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.tr_rcpt_detl to min_user ;

