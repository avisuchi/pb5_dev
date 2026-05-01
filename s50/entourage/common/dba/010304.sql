//drop table min.tr_hguest_tabkopt
//;
//drop table min.tr_hguest_tabk
//;
//drop table min.df_option
//;
//drop table min.df_funtype
//;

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

	
		
		
