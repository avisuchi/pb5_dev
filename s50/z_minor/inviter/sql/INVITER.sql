//drop table	min.df_inviter	;
//
//create table 	min.df_inviter		
//(	min_uid				varchar(50)		not null	default current user	,
//	min_mid				varchar(50)											  	,
//	min_stat				varchar(50)											  	,
// 	inviter_ix			numeric(18,0)	not null								,
//	pre_fix				varchar(10)											  	,
//	name_prn				varchar(50)		not null							  	,
//	personalised		varchar(50)											  	,
//	index_on				varchar(50)											  	,
//	address				varchar(250)										  	,
//	city					varchar(50) 										  	,
//   country  			varchar(50) 										  	,
//	pin_cd				varchar(50) 										  	,
//	tel_no_o				varchar(50) 										  	,
//	tel_no_r				varchar(50) 										  	,
//	tel_no_m				varchar(50) 										  	,
//   ref_by				varchar(50) 										  	,
//	ref_reason			varchar(250) 										  	,
//	
//	primary key (inviter_ix)		
//);
//
//grant all on min.df_inviter to min_user		;	


//create unique index name_prn on min.df_inviter (name_prn);

create table 	min.df_event		
(	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	event_ix				numeric(18,0)	not null								,
	event_cd				varchar(30)												,
	event_title			varchar(100)											,
	event_date			date														,
	event_location		varchar(300)											,
	notes					varchar(500)											,
	primary key (event_ix)		
);

grant all on min.df_event to min_user		;	

create table 	min.tr_event_invite		
(	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
	event_invite_ix	numeric(18,0)	not null								,
 	event_ix				numeric(18,0)	not null
							references  min.df_event(event_ix)			,
	inviter_ix			numeric(18,0)	not null	
							references  min.df_inviter(inviter_ix)		,
	notes					varchar(500)											,
	primary key (event_invite_ix)		
);

grant all on min.tr_event_invite to min_user		;	

create unique index event_invite on min.tr_event_invite (event_ix,inviter_ix);


alter table min.df_inviter add(
	card_type				varchar(20),
	city_o					varchar(50),
	pin_cd_o					varchar(50)); 

alter table min.xf_inviter add(
	card_type				varchar(20),
	city_o					varchar(50),
	pin_cd_o					varchar(50)); 

