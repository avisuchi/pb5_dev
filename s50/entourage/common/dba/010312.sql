create table min.df_subses
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	subses_ix 			numeric(18,0),
	session_ix			numeric(18,0) not null,
	sub_session_ix		numeric(18,0) not null,
	remarks 				varchar(250),
	primary key (subses_ix),
	foreign key (session_ix) references min.df_session( session_ix ),
	foreign key (sub_session_ix) references min.df_session( session_ix )
)
;
// note : no srl no. provided. if reqd, it should be present in df_session and not here

grant all on min.df_subses to min_user
;

create unique index df_subses_u1 on min.df_subses( session_ix, sub_session_ix )
;

create table min.df_subtbl
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	subtbl_ix 			numeric(18,0),
	table_ix				numeric(18,0) not null,
	sub_table_ix		numeric(18,0) not null,
	remarks 				varchar(250),
	primary key (subtbl_ix),
	foreign key (table_ix) references min.df_table( table_ix ),
	foreign key (sub_table_ix) references min.df_table( table_ix )
)
;

grant all on min.df_subtbl to min_user
;

create unique index df_subtbl_u1 on min.df_subtbl( table_ix, sub_table_ix )
;

create table min.tr_hguest_tabkdtl
(
		hguest_ix			numeric(18,0),		
		hguest_tabkdtl_ix	numeric(18,0),
		slno					numeric(4,0),
		pos_ix				numeric(18,0),
		table_ix				numeric(18,0),
		for_dt				date,		
		session_ix			numeric(18,0),
		book_slno			numeric(4,0),
		book_stat			char(2),
		book_chk				numeric(12,0), // := 0 for OK  
												 	// := hguest_ix for Others 
)
;

grant all on min.tr_hguest_tabkdtl to min_user
;

create unique index table_already_booked_2 on min.tr_hguest_tabkdtl( table_ix, session_ix, for_dt, book_slno, book_chk )
;

create index tr_hguest_tabkdtl_dt on min.tr_hguest_tabkdtl( for_dt )
;



create index tr_hguest_tabk_dt on min.tr_hguest_tabk( for_dt )
;