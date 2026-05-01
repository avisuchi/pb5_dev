//drop table min.tr_telcalls
//;
//drop table min.df_telrt
//;
//drop table min.t$_epabx_rtn
//;
//drop table min.t$_epabx_req
//;

//drop table min.tr_wakeup
//;

create table min.t$_epabx_req
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
	computer_name	varchar(50),
	session_id		numeric(12,0),
	req_id			numeric(12,0),
	immediate_flg	char(1),
	req_type			char(10),
	room_ix			numeric(12,0),
	parm				varchar(200)
)
;
create table min.t$_epabx_rtn
(	computer_name	varchar(50),
	session_id		numeric(12,0),
	req_id			numeric(12,0),
	return_code		numeric(5,0)
)
;

create table min.df_telrt
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	telrt_ix			numeric(18,0),
  	hotel_ix 		numeric(18,0),
	wef_dt			date,			
	from_called_no	varchar(50),
	to_called_no	varchar(50),
	from_time		time,
	to_time			time,
	unit_seconds	numeric(6),
	unit_rate		numeric(16,6),
	flat_rate		numeric(12,2),
	conversion_rate				numeric(12,6),
	cgpost_ix		numeric(18,0),
	call_type		varchar(10),
	primary key (telrt_ix),
	foreign key (hotel_ix) references min.df_hotel,
	foreign key (cgpost_ix) references min.df_cgpost
)
;

create table min.tr_telcalls
( 	telcalls_ix		numeric(18,0),
  	hotel_ix 		numeric(18,0),
	room_ix			numeric(18,0),
	hguest_ix		numeric(18,0),
	chrg_ix			numeric(18,0),
	chrg_dt			date,
	extn_no			numeric(7,0),
	called_no		varchar(50),
	call_start_dtm	datetime,
	call_seconds	numeric(6,0),
	pnt_chrg			numeric(12,2),
	call_type		varchar(10),
	remarks			varchar(50)
// note: no primary key to be defined for this table.
//	also: NO unique indexes, foreign keys, or any other constraints
//	as  : it is important that entry to this table should not fail for any reason
// 		as this is the only record of telephone calls reported by epabx
//			( Even primary key generation can fail sometimes )
)
;	

create index tr_telcalls_i1 on min.tr_telcalls(chrg_dt)
;



	
	
create table min.tr_wakeup
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	wakeup_ix 		numeric(18,0)not null,
	room_ix 			numeric(18,0)not null,
	wakeup_dtm 		datetime,
	epabx_chkd		char(1),
	cancel_yn 		char(1),
	notes				varchar(250),
	primary key (wakeup_ix),
	foreign key (room_ix) references min.df_room(room_ix)
)
;

grant all on min.tr_wakeup to min_user ;	

	