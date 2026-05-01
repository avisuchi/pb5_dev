 //  SQL For Minisoft House Keeping  // //


grant connect to minsys identified by minsys ;

grant dba to minsys;


//Minisoft Constant

drop table min.df_site ;

create table	min.df_site						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	site_ix				numeric(18,0)	not null								,
	site_cd				varchar(20)												,
	site_title			varchar(100)											,
	site_seq_min		numeric(12,0)											,
	site_seq_max		numeric(12,0)											,
	notes					varchar(200)											,	
	primary key (site_ix)			
)
;


drop table	minsys.min_const		;

create table	minsys.min_const
(
	const_ix					numeric(18,0)	not null		,
	const_user				varchar(50)		not null		,
	const_name 				varchar(50)		not null		,
	const_value				varchar(500) 					,
	const_default 			varchar(50) 					,
	const_remarks 			varchar(100) 					,
	co_ix						numeric(18,0)					,
	primary key	(const_ix)									
)	;

grant all on minsys.min_const to min_user		;


//Sequence

drop table	minsys.min_seq		;

create table	minsys.min_seq
(	
	seq_name					varchar(30)		not null		,
	seq_value				numeric(18,0)	not null		,
	primary key	(seq_name)									
)	;

grant all on minsys.min_seq to min_user ;



Accounting Year Info.

drop table	min.df_acyear		;

create table	min.df_acyear						
(	
	acyear_ix			numeric(18,0)	not null								,
	short_yr				varchar(50)		not null								,
	long_yr				varchar(50) 											,
	from_dt				date 														,
	to_dt 				date														,
	acyr_closed_yn		varchar(3)												,
	primary key (acyear_ix)			
);

grant all on min.df_acyear	to min_user		;	

alter table		min.df_acyear	
	add unique	( short_yr )	;	


Company Group Info.

drop table	min.df_co_group		;

create table	min.df_co_group						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	co_group_ix			numeric(18,0)	not null								,
	co_group_cd			varchar(20)												,
	co_group_title		varchar(100)											,
	notes					varchar(200)											,	
	primary key (co_group_ix)			
);

grant all on min.df_co_group	to min_user		;	

CREATE UNIQUE INDEX "co_grp_cd"
        ON "min"."df_co_group"
        ("co_group_cd" );
 
 
CREATE UNIQUE INDEX "co_grp_title"
        ON "min"."df_co_group"
        ("co_group_title" );


Company Info.

drop table	min.df_co		;

create table	min.df_co						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	co_ix					numeric(18,0)	not null								,
	co_cd					varchar(15)		not null								,
	co_title				varchar(100)	not null								,
	address				varchar(200) 											,
	itax					varchar(50) 											,
	stax 					varchar(200)											,
	notes					varchar(500)											,	
	co_group_ix			numeric(18,0)											,
	primary key (co_ix)															,
	foreign key co_gr_fk (co_group_ix)	references min.df_co_group (co_group_ix)				
);

grant all on min.df_co	to min_user		;	

alter table		min.df_co	
	add unique	( co_cd )	;	

alter table		min.df_co	
	add unique	( co_title )	;	


//Login Control

drop table minsys.min_login_ctrl	;

create table minsys.min_login_ctrl
(
	dummy				numeric(1,0)
);

grant all on minsys.min_login_ctrl	to min_user	;

insert into minsys.min_login_ctrl
	(dummy) values (0);


//Lock

drop table min.min_lock	;

create table min.min_lock
(
	lock_ix				numeric(18,0),
	session_id			numeric(18,0),
	user_dtls			varchar(100)
);

grant all on min.min_lock to min_user	;


// Date Limits 

drop table min.df_dl	;

create table min.df_dl 
(
	dl_id				varchar(10)			,
 	min_dl			varchar(128)		,
 	primary key (dl_id)
);

grant all on min.df_dl to min_user	;

