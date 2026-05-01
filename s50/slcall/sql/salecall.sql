// //  Tables For Sales Call   // //


//Sales Call Information

drop table	min.df_slcall	;

create table 	min.df_slcall		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	slcall_ix			numeric(18,0)	not null								,
	guest_co				varchar(200)											,
	contact_per			varchar(200)											,
	per_desig			varchar(100)											,
	tele_nos				varchar(100)											,
	fax_nos				varchar(100)											,
	mobile_nos			varchar(100)											,
	email_addr			varchar(200)											,
	busi_nature			varchar(100)											,
	hotel_use_taj		varchar(1)												,
	hotel_use_oberoi	varchar(1)												,
	hotel_use_park		varchar(1)												,
	hotel_use_hhi		varchar(1)												,
	hotel_use_kenil	varchar(1)												,
	hotel_use_other	varchar(1)												,
	other_hotel			varchar(100)											,
	room_nights_nos	varchar(100)											,	
	remarks				varchar(500)											,	
	offer_letter_no	varchar(50)												,	
	offer_letter_dt	date														,
	confr_letter_no	varchar(50)												,	
	confr_letter_dt	date														,		
	sales_person		varchar(200)											,
	last_call_dt		date														,		
	last_call_remark	varchar(500)											,	
	update_date			date														,		
	update_time			time														,		
	primary key (slcall_ix)		
);

grant all on min.df_slcall to min_user		;	

