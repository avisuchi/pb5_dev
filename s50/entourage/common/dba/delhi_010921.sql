//window w_indent_report

alter table min.df_telrt add
(
	conversion_rate				numeric(12,6)
)
;

update min.df_telrt set conversion_rate = 0 where conversion_rate is null;
commit ;

create table min.df_funtype
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	funtype_ix 			numeric(18,0),
	funtype_cd 			varchar(15) not null,
	funtype_title 		varchar(50) not null,
	remarks 				varchar(250),
	primary key (funtype_ix)
)
;

grant all on min.df_funtype to min_user
;

create table min.df_option
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
  	option_ix 		numeric(18,0),
	print_pos		numeric(9,4),
	category_title	varchar(50),
  	group_title		varchar(50) not null,
  	option_title_1 varchar(50) not null,
	defa_value_1	varchar(50),
	defa_value_2	varchar(50),
	defa_value_3	varchar(50),
	primary key (option_ix)
)
;
grant all on min.df_option to min_user
;



create table min.tr_hguest_tabk
(
		hguest_ix			numeric(18,0),		
		hguest_tabk_ix		numeric(18,0),
		slno					numeric(4,0),
		pos_ix				numeric(18,0),
		table_ix				numeric(18,0),
		for_dt				date,		
		session_ix			numeric(18,0),
		book_slno			numeric(4,0),
		book_stat			char(2),
		from_dtm				datetime,
		duration				time,
		book_chk				numeric(12,0), // := 0 for OK  
												 	// := hguest_ix for Others 
		expect_pax			numeric(5,0),
		guar_pax				numeric(5,0),
		tabk_rt				numeric(12,2),
		taxes_desc			varchar(50),
		remarks				varchar(500),

		funtype_ix			numeric(18,0),
		occasion				varchar(250),
		spl_requirement	varchar(500),
		gen_requirement	varchar(500),
		board_to_read		varchar(500),
		booked_by			varchar(50),
		host					varchar(50),
		chief_guest			varchar(50),

		primary key (hguest_tabk_ix),
		foreign key (hguest_ix) references min.tr_hguest(hguest_ix),
		foreign key (pos_ix) references min.df_pos(pos_ix),
		foreign key (table_ix) references min.df_table(table_ix),
		foreign key (session_ix) references min.df_session(session_ix),
		foreign key (funtype_ix) references min.df_funtype(funtype_ix)
)
;

grant all on min.tr_hguest_tabk to min_user
;

create unique index table_already_booked on min.tr_hguest_tabk( table_ix, session_ix, for_dt, book_slno, book_chk )
;



create table min.tr_hguest_tabkopt
(		hguest_ix			numeric(18,0),		
		hguest_tabkopt_ix	numeric(18,0),
		slno					numeric(4,0),
		group_print_pos	numeric(9,4),
		group_title			varchar(50),
		item_title			varchar(50),
		selected				char(1), // Y/N
		remarks				varchar(50),
		notes					varchar(50),
		primary key (hguest_tabkopt_ix),
		foreign key (hguest_ix) references min.tr_hguest( hguest_ix )
)
;
grant all on min.tr_hguest_tabkopt to min_user
;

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



alter table min.df_inv_item add
(	shortcut_cd			varchar(20)
)
;



alter table min.df_table add 
(
	quick_mode					char(1)
)
;

drop table min.di_table_block
;
create table min.di_table_block
(
	min_uid				varchar(50),	
	min_udt				datetime,
	min_node				varchar(50),
	table_ix				numeric(18,0),
	session_dt			date,
	session_ix			numeric(18,0),
	session_id			numeric(12,0),
	block_stat			char(1),
	guest_title			varchar(50),
	primary key (session_dt, session_ix, table_ix)	
)
;
grant all on min.di_table_block to min_user
;

alter table	min.df_item	add
(	
	rol_qnty			numeric(18,4)												,
	ord_qnty			numeric(18,4)												
);

update min.df_item
	set min_qnty = max_qnty,
		 max_qnty = min_qnty;
// !do not execute second time

commit ;



alter table min.df_guest add ( rtlist_ix numeric(18,0) );
alter table min.df_guest add foreign key ( rtlist_ix )
			references min.df_rtlist( rtlist_ix ) ;

alter table min.tr_rmbk add ( guest_ix numeric( 18,0 ));
alter table min.tr_rmbk add foreign key ( guest_ix ) 
			references min.df_guest( guest_ix );

alter table min.df_guest add ( room_disc_perc numeric( 6, 2 ),
										 room_svchg_perc numeric( 6,2));

update min.df_guest set 		 room_svchg_perc = 10
	where room_svchg_perc is null;
commit ;

alter table min.df_table add ( min_person	numeric(5,0) );

