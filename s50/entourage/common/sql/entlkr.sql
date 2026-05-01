//drop table min.tr_lkri
//;
//drop table min.df_locker
//;
//
create table min.df_locker
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
  	locker_ix 		numeric(18,0),
  	locker_no 		varchar(50) not null,
  	hotel_ix 		numeric(18,0),
	lost_flg			char(1), //Lost/Block
	notes				varchar(200),

	primary key (locker_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix)
)
;

create table min.tr_lkri
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	min_ouid			varchar(50),
	min_oudt			datetime,

	lkri_ix			numeric(18,0),
	hotel_ix			numeric(18,0),
	locker_ix		numeric(18,0),
	locker_unique_ix	numeric(18,0),
	misc_article	varchar(50),
	remarks			varchar(50),
	hguest_ix		numeric(18,0),
	issu_dt			datetime,
	rcpt_dt			datetime,
	lost_flg			char(1),
	
	notes				varchar(200),
	primary key (lkri_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (locker_ix) references min.df_locker(locker_ix),
	foreign key (hguest_ix) references min.tr_hguest(hguest_ix)
)
;

create unique index tr_lkri_i1 on min.tr_lkri(locker_unique_ix)
;
create index tr_lkri_i2 on min.tr_lkri(rcpt_dt)
;
create index tr_lkri_i3 on min.tr_lkri(issu_dt)
;
	
	
