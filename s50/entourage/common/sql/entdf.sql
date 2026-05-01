//drop table min.df_guest_cmplnt 
//;
//drop table min.df_option
//;
//drop table min.df_funtype
//;
//drop table min.df_usercb
//;
//drop table min.df_rsvmode
//;
//drop table min.df_rsvsrc
//;
//drop table min.df_cgpost_detl
//;
//drop table min.df_cgpost
//;
//drop table min.df_pos
//;
//drop table min.df_postype
//;
//drop table min.df_cgtype
//;
//drop table min.df_tag
//;
//drop table min.df_cust_pos
//;
//drop table min.df_cust
//;
//drop table min.df_rmrt_detl
//;
//drop table min.df_rmrt
//;
//drop table min.df_occu
//;
//drop table min.df_rtlist_disc
//;
//drop table min.df_rtlist
//;
//drop table min.df_mlplan_cgtype
//;
//drop table min.df_mlplan_detl
//;
//drop table min.df_mlplan
//;
//drop table min.df_meal
//;
//drop table min.df_room_dsbl
//;
//drop table min.df_room_ngbr
//;
//drop table min.df_room_attr
//;
//drop table min.df_room
//;
//drop table min.df_rmstat
//;
//drop table min.df_splsrv
//;
//drop table min.df_rmtype_held
//;
//drop table min.df_location
//;
//drop table min.df_attrib
//;
//drop table min.df_rmtype
//;
//drop table min.df_ctry
//;
//drop table min.df_curry
//;
//drop table min.df_class
//;
//drop table min.df_taxexm
//;
//drop table min.df_tax
//;
//drop table min.df_hotel
//;
//drop table min.df_trg
//;
//drop table min.df_dt
//;

create table min.df_dt // to be populated with all dates for 20 years 
(
	dt			date,
	primary key (dt)
)
;

create table min.df_trg // used to restrict kot/bill entries after max(trg_dt)
(
	trg_dt		date
)
;

create table min.df_hotel
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
  	hotel_ix 		numeric(18,0),
  	hotel_cd 		varchar(20) not null,
  	hotel_title 	varchar(50) not null,
  	address 			varchar(250),
  	co_ix 			numeric(18,0),
	primary key (hotel_ix),
	foreign key (co_ix) references min.df_co(co_ix),
)
;
create unique index df_hotel_i1 on min.df_hotel(hotel_cd)
;
create unique index df_hotel_i2 on min.df_hotel(hotel_title)
;
create table min.df_tax
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	tax_ix 			numeric(18,0),
	tax_cd 			varchar(15) not null,
	tax_title 		varchar(50) not null,
	tax_perc 		numeric(6,2),
	tax_type 		char(1),
	ac_ix				numeric(18,0),
	perc_type		char(1),
	stax_ix			numeric(18,0),
	ltax_ix			numeric(18,0),
	chrg_type		char(1),
	prn_pos			numeric(6,2),
	primary key (tax_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix),
	foreign key stax_ix(stax_ix) references min.df_stax,
	foreign key ltax_ix(ltax_ix) references min.df_ltax
)
;
// references to df_stax & df_ltax will give problems if
//		pos tables not created. 

create unique index df_tax_i1 on min.df_tax(tax_cd)
;
create unique index df_tax_i2 on min.df_tax(tax_title)
;
create table min.df_taxexm
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50), 
	taxexm_ix 		numeric(18,0),
	taxexm_cd 		varchar(15) not null,
	taxexm_title 	varchar(50) not null,
	exempt_tax_types varchar(50),
	primary key (taxexm_ix)
)
;
create unique index df_taxexm_i1 on min.df_taxexm(taxexm_cd)
;
create unique index df_taxexm_i2 on min.df_taxexm(taxexm_title)
;
create table min.df_class
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	class_ix 		numeric(18,0),
	class_cd 		varchar(15) not null,
	class_title 	varchar(50) not null,
	taxexm_ix		numeric(18,0),
	primary key (class_ix),
	foreign key (taxexm_ix) references min.df_taxexm(taxexm_ix)
)
;
create unique index df_class_i1 on min.df_class(class_cd)
;
create unique index df_class_i2 on min.df_class(class_title)
;
create table  min.df_curry
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	curry_ix 		numeric(18,0),
	curry_cd 		varchar(15) not null,
	curry_title 	varchar(50) not null,
	name_1			varchar(50),
	name_2			varchar(50),
	symbol_1 		varchar(10),
	symbol_2 		varchar(10),
	exch_rt_dtm		datetime,
	cash_exrt		numeric(12,4),								
	tvcq_exrt		numeric(12,4),
	primary key (curry_ix)
)
;
create unique index df_curry_i1 on min.df_curry(curry_cd)
;
create unique index df_curry_i2 on min.df_curry(curry_title)
;
create table  min.df_ctry
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	ctry_ix 			numeric(18,0),
	ctry_cd 			varchar(15) not null,
	ctry_title 		varchar(50) not null,
	curry_ix 		numeric(18,0),
	primary key (ctry_ix),
	foreign key (curry_ix) references min.df_curry(curry_ix)
)
;
create unique index df_ctry_i1 on min.df_ctry(ctry_cd)
;
create unique index df_ctry_i2 on min.df_ctry(ctry_title)
;
create table  min.df_rmtype
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	rmtype_ix 		numeric(18,0),
	rmtype_cd 		varchar(15) not null,
	rmtype_title	varchar(50) not null,
	primary key (rmtype_ix)
)
;
create unique index df_rmtype_i1 on min.df_rmtype(rmtype_cd)
;
create unique index df_rmtype_i2 on min.df_rmtype(rmtype_title)
;
create table  min.df_attrib
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	attrib_ix 		numeric(18,0),
	attrib_cd 		varchar(15) not null,
	attrib_title 	varchar(50) not null,
	primary key (attrib_ix)
)
;
create unique index df_attrib_i1 on min.df_attrib(attrib_cd)
;
create unique index df_attrib_i2 on min.df_attrib(attrib_title)
;
create table  min.df_location
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	location_ix 	numeric(18,0),
	location_cd    varchar(15) not null,
	location_title	varchar(50) not null,
	primary key (location_ix)
)
;
create unique index df_location_i1 on min.df_location(location_cd)
;
create unique index df_location_i2 on min.df_location(location_title)
;
create table  min.df_rmtype_held
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	rmtype_held_ix	numeric(18,0),
	hotel_ix			numeric(18,0),
	rmtype_ix		numeric(18,0),
	room_held		numeric(4,0),
	remarks			varchar(50),
	primary key(rmtype_held_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix)
)
;
create table  min.df_splsrv
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	splsrv_ix 		numeric(18,0),
	splsrv_cd 		varchar(15) not null,
	splsrv_title 	varchar(50) not null,
	remarks 			varchar(250),
	primary key (splsrv_ix)
)
;
create unique index df_splsrv_i1 on min.df_splsrv(splsrv_cd)
;
create unique index df_splsrv_i2 on min.df_splsrv(splsrv_title)
;

create table min.df_rmstat
(  min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50), 
	rmstat_ix 		numeric(18,0),
	rmstat_cd 		varchar(15) not null,
	rmstat_title 	varchar(50) not null,
	rmstat_avlbl_pref numeric(2),
	allow_chkin		char(1),
	primary key (rmstat_ix)
)
;
create unique index df_rmstat_i1 on min.df_rmstat(rmstat_cd)
;
create unique index df_rmstat_i2 on min.df_rmstat(rmstat_title)
;

create table  min.df_room
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	room_ix 			numeric(18,0),
	room_no 			varchar(10) not null,
	room_title 		varchar(50) not null,
	tel_extn_1 		numeric(5,0),
	tel_extn_2 		numeric(5,0),
	rmtype_ix 		numeric(18,0),
	hotel_ix 		numeric(18,0),
	loc_1_ix 		numeric(18,0),
	loc_2_ix			numeric(18,0),
	dsbl				char(1),
	disable_from_dt	date,
	disable_to_dt		date,
	rmstat_ix		numeric(18,0),
	remarks			varchar(250),
	primary key (room_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (loc_1_ix) references min.df_location(location_ix),
	foreign key (loc_2_ix) references min.df_location(location_ix),
	foreign key (rmstat_ix) references min.df_rmstat(rmstat_ix)
)
;
create unique index df_room_i1 on min.df_room(room_no)
;
create unique index df_room_i2 on min.df_room(room_title)
;
create index df_room_i3 on min.df_room(tel_extn_1 )
;
create index df_room_i4 on min.df_room(tel_extn_2 )
;
create table min.df_room_attr
(	room_ix 			numeric(18,0),
	room_attr_ix 	numeric(18,0),
	slno 				numeric(4,0),
	attrib_ix 		numeric(18,0),
	primary key (room_attr_ix),
	foreign key (room_ix) references min.df_room(room_ix),
	foreign key (attrib_ix) references min.df_attrib(attrib_ix)
)
;
create table min.df_room_ngbr
(	room_ix 			numeric(18,0),
	room_ngbr_ix 	numeric(18,0),
	slno 				numeric(4,0),
	ngbr_room_ix 	numeric(18,0),
	link_type 		char(1),
	primary key (room_ngbr_ix),
	foreign key (room_ix) references min.df_room(room_ix),
	foreign key (ngbr_room_ix) references min.df_room(room_ix)
)
;
create table min.df_room_dsbl
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	room_dsbl_ix	numeric(18,0),	
	room_ix 			numeric(18,0),
	dsbl				char(1),
	disable_from_dt	date,
	disable_to_dt		date,
	remarks			varchar(250),
	commissioned	char(1),
	primary key (room_dsbl_ix),
	foreign key (room_ix) references min.df_room(room_ix)
)
;

create table min.df_meal
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	meal_ix 			numeric(18,0),
	meal_cd 			varchar(15) not null,
	meal_title 		varchar(100) not null,
	primary key (meal_ix)
)	
;
create unique index df_meal_i1 on min.df_meal(meal_cd)
;
create unique index df_meal_i2 on min.df_meal(meal_title)
;
create table  min.df_mlplan
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	mlplan_ix 		numeric(18,0),
	mlplan_cd 		varchar(15) not null,
	mlplan_title	varchar(100) not null,
	primary key (mlplan_ix)
)	
;
create unique index df_mlplan_i1 on min.df_mlplan(mlplan_cd)
;
create unique index df_mlplan_i2 on min.df_mlplan(mlplan_title)
;
create table min.df_mlplan_detl
(	mlplan_ix 		numeric(18,0),
	mlplan_detl_ix numeric(18,0),
	slno 				numeric(4,0),
	meal_ix			numeric(18,0),
	primary key (mlplan_detl_ix),
	foreign key (meal_ix) references min.df_meal(meal_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix)
)
;
drop table min.df_mlplan_cgtype;
create table min.df_mlplan_cgtype
// if diff cgtype combinations exist for a mealplan ,
//		it has to be entered as separate mealplans,
//		as rates will vary with each combination
(
	mlplan_ix			numeric(18,0),
	mlplan_cgtype_ix	numeric(18,0),
	slno					numeric(4,0),
	cgtype_ix			numeric(18,0),
	primary key (mlplan_cgtype_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix)
)
;


create table  min.df_rtlist
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	rtlist_ix 		numeric(18,0),
	rtlist_cd 		varchar(15) not null,
	rtlist_title 	varchar(50) not null,
	cust_ix			numeric(18,0),
	primary key (rtlist_ix)
)
;
create unique index df_rtlist_cust_i1 on min.df_rtlist(cust_ix)
;
create unique index df_rtlist_i1 on min.df_rtlist(rtlist_cd)
;
create unique index df_rtlist_i2 on min.df_rtlist(rtlist_title)
;

create table min.df_rtlist_disc
(	rtlist_ix 		numeric(18,0),
	rtlist_disc_ix numeric(18,0),
	slno 				numeric(4,0),
	hotel_ix			numeric(18,0),
	cgtype_ix		numeric(18,0),
   pos_ix 			numeric(18,0),
	disc_perc		numeric(6,2),
	svchg_perc		numeric(6,2),
	valid_from_dt	date,
	valid_to_dt		date,
	part_no			numeric(4,0),
	primary key (rtlist_disc_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix)
)
;



create table min.df_occu
( 	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	occu_ix				numeric(18,0),
	occu_cd				varchar(15) not null,
	occu_title			varchar(50) not null,
	persons				numeric(1,0),
	defa_flg				char(1), //Y/N
	primary key (occu_ix)
)
;
create unique index df_occu_i1 on min.df_occu(occu_cd)
;
create unique index df_occu_i2 on min.df_occu(occu_title)
;
create table min.df_rmrt
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	min_ouid			varchar(50),
	min_oudt			datetime,
 	rmrt_ix 			numeric(18,0),
	hotel_ix			numeric(18,0),
	rtlist_ix 		numeric(18,0),
	rmtype_ix 		numeric(18,0),
	mlplan_ix 		numeric(18,0),
	curry_ix 		numeric(18,0),
	occu_ix			numeric(18,0),
	valid_day_nos 	char(15),
	valid_from_dt			date,
	valid_to_dt				date,
	mlplan_style			numeric(1,0), 
// no character/digit is to be used in more than one of these options
// eg. rigidity can be D/C, so deficit cannot be D/C 
	mlplan_rigidity		char(1), 
	mlplan_deficit			char(1),
	mlplan_remarks 		varchar(50),
	mlplan_ac_ix			numeric(18,0),
	primary key (rmrt_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix),
	foreign key (curry_ix) references min.df_curry(curry_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
 	foreign key (mlplan_ac_ix) references min.df_ac(ac_ix)
)
;
create unique index df_rmrt_U1 on min.df_rmrt(rtlist_ix, rmtype_ix, mlplan_ix, curry_ix, valid_from_dt, valid_day_nos)
;

create table min.df_rmrt_detl
(	rmrt_ix 			numeric(18,0),
	rmrt_detl_ix 	numeric(18,0),
	slno 				numeric(4,0),
	valid_from_dt 	date,
	valid_to_dt 	date,
	basic_rt			numeric(10,2),
	extra_bed_rt	numeric(10,2),
	extra_adult_rt	numeric(10,2),
	extra_child_rt	numeric(10,2),
	extra_youth_rt	numeric(10,2),
	occu_ix			numeric(18,0),
	primary key (rmrt_detl_ix),
	foreign key (rmrt_ix) references min.df_rmrt(rmrt_ix),
	foreign key (occu_ix) references min.df_occu(occu_ix)
)
;


drop table min.df_rmrt_meal;
create table min.df_rmrt_meal
(
	rmrt_ix				numeric(18,0),
	rmrt_meal_ix		numeric(18,0),
	slno					numeric(4,0),
	meal_ix				numeric(18,0),
	pos_ix				numeric(18,0),
	session_ix			numeric(18,0),
	adult_rt				numeric(12,2),
	youth_rt				numeric(12,2),
	child_rt				numeric(12,2),
	free_flg				char(1),
	primary key (rmrt_meal_ix),
	foreign key (rmrt_ix) references min.df_rmrt(rmrt_ix),
	foreign key (meal_ix) references min.df_meal(meal_ix),
	foreign key (session_ix) references min.df_session(session_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix)
);

create unique index df_rmrt_meal_U1 on min.df_rmrt_meal(rmrt_ix, meal_ix)
;

create table min.df_cust
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	cust_ix 			numeric(18,0),
	cust_cd 			varchar(15) not null,
	cust_title 		varchar(50) not null,
	trg_nights 		numeric(7,0),
	rtlist_ix 		numeric(18,0),
	disc_perc		numeric(6,2),
	ac_ix				numeric(18,0),
	svchg_perc		numeric(10,2),
	address 			varchar(200),
	remarks 			varchar (250),
	cust_class 			varchar(250),
	sales_emp_ix 			numeric( 18,0 ),
	ac_emp_ix 			numeric( 18,0 ),
        location                        varchar(50),
	phone_no 			varchar(50),
	fax_no 				varchar(50),
	cell_no 			varchar(50),
	email 				varchar(100),
	cont_per 			varchar(100),
	loc_prn_yn			char(1),	
	banquet_cust_class varchar(50),
	bnq_emp_ix 	numeric(18,0),
	primary key (cust_ix),
	foreign key (bnq_emp_ix)references min.df_py_emp (emp_ix),
	foreign key ( sales_emp_ix ) references min.df_py_emp( emp_ix ),
	foreign key ( ac_emp_ix ) references min.df_py_emp( emp_ix ),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix)
)
;
create unique index df_cust_i1 on min.df_cust(cust_cd)
;
create unique index df_cust_i2 on min.df_cust(cust_title)
;


create table min.df_cust_pos // abandoned
(	cust_ix 		numeric(18,0),
	cust_pos_ix numeric(18,0),
	slno 				numeric(4,0),
	hotel_ix			numeric(18,0),
   pos_ix 			numeric(18,0),
	disc_perc		numeric(6,2),
	from_chkin_dt	date,
	primary key (cust_pos_ix),
	foreign key (cust_ix) references min.df_cust(cust_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix)
)
;



create table min.df_tag
(	min_uid 				varchar(50),
 	min_udt 				datetime,
 	min_mid 				varchar(50),
 	min_stat 			varchar(50),
	tag_ix 				numeric(18,0),
	tag_cd 				varchar(15) not null,
	tag_title 			varchar(50) not null,
	rtlist_ix 			numeric(18,0),
	commission_perc	numeric(6,2),
	disc_perc			numeric(6,2),
	svchg_perc			numeric(10,2),
	primary key (tag_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix)
)
;
create unique index df_tag_i1 on min.df_tag(tag_cd)
;
create unique index df_tag_i2 on min.df_tag(tag_title)
;
create table min.df_cgtype
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	cgtype_ix 		numeric(18,0),
	cgtype_cd 		varchar(15) not null,
	cgtype_title 	varchar(50) not null,
	svchg_perc		numeric(6,2),
	prn_pos			numeric(6,2),
	primary key (cgtype_ix)
)
;
create unique index df_cgtype_i1 on min.df_cgtype(cgtype_cd)
;
create unique index df_cgtype_i2 on min.df_cgtype(cgtype_title)
;
create table min.df_postype
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	postype_ix 		numeric(18,0),
	postype_cd 		varchar(15) not null,
	postype_title 	varchar(50) not null,
	primary key (postype_ix)
)
;
create unique index df_postype_i1 on min.df_postype(postype_cd)
;
create unique index df_postype_i2 on min.df_postype(postype_title)
;
create table min.df_pos
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	pos_ix 			numeric(18,0),
	pos_cd 			varchar(15) not null,
	pos_title 		varchar(50) not null,
	postype_ix 		numeric(18,0),
	hotel_ix 		numeric(18,0),
 	item_types		varchar(50),
	blno_seq			varchar(15),
	blno_incl_prfx	char(1), //Y/N	
	kot_no_reqd		char(1),
 	pb_ix				numeric(18,0),
	sale_ac_ix		numeric(18,0),
	stax_ac_ix		numeric(18,0),
	surch_ac_ix		numeric(18,0),
	srv_chrg_ac_ix	numeric(18,0),
	expn_ac_ix		numeric(18,0),
	tips_ac_ix		numeric(18,0),
	disc_ac_ix		numeric(18,0),
	othr_ac_ix		numeric(18,0),
	rnd_off_ac_ix	numeric(18,0),
	cb_ac_ix			numeric(18,0),
	stax_no 		varchar (50),
	primary key (pos_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (postype_ix) references min.df_postype(postype_ix),
	foreign key pos_sale (sale_ac_ix) references min.df_ac,
	foreign key pos_stax (stax_ac_ix) references min.df_ac,
	foreign key pos_surch (surch_ac_ix) references min.df_ac ,
	foreign key pos_srv_chrg (srv_chrg_ac_ix) references min.df_ac,
	foreign key pos_expn (expn_ac_ix) references min.df_ac,
	foreign key pos_tips (tips_ac_ix) references min.df_ac,
	foreign key pos_disc (disc_ac_ix) references min.df_ac,
	foreign key pos_othr (othr_ac_ix) references min.df_ac,
	foreign key pos_rnd_off (rnd_off_ac_ix) references min.df_ac,
	foreign key pos_cb_ac (cb_ac_ix) references min.df_ac
)
;
create unique index df_pos_i1 on min.df_pos(pos_cd)
;
create unique index df_pos_i2 on min.df_pos(pos_title)
;
create table min.df_cgpost
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	cgpost_ix 		numeric(18,0),
	cgpost_cd 		varchar(15) not null,
	cgpost_title 	varchar(50) not null,
	cgtype_ix 		numeric(18,0),
	pos_ix 			numeric(18,0),
	pb_ix 			numeric(18,0),
	acc_type 		char(1),//'0'/'1'
	payment_type 	char(1),
	description		varchar(100),
	disc_appl		char(1),//Yes,No
	drcr 				char(1),
	post_type 		char(1), 
	round_flg		numeric(4,2),
	ref_no_prfx		varchar(10),
	pay_mode_ix		numeric(18,0),
	pay_mode_type	varchar(50),
	revenue_type 	char(1),
	primary key (cgpost_ix),
	foreign key (pb_ix) references min.df_pb(pb_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix),
	foreign key (pay_mode_ix) references min.df_pay_mode(pay_mode_ix)
)
; 
create unique index df_cgpost_i1 on min.df_cgpost(cgpost_cd)
;
create unique index df_cgpost_i2 on min.df_cgpost(cgpost_title)
;
create table min.df_cgpost_detl
(	cgpost_ix 		numeric(18,0),
	cgpost_detl_ix numeric(18,0),
	slno 				numeric(4,0),
   ac_ix 			numeric(18,0),
	drcr 				char(1),
	tax_ix 			numeric(18,0),
	post_type 		char(1), 
	tax_perc			numeric(6,2),
	perc_type		char(1),
	primary key (cgpost_detl_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix),
	foreign key (tax_ix) references min.df_tax(tax_ix),
	foreign key (cgpost_ix) references min.df_cgpost(cgpost_ix)
)
;

create table  min.df_rsvsrc
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	rsvsrc_ix 		numeric(18,0),
	rsvsrc_cd 		varchar(15) not null,
	rsvsrc_title 	varchar(50) not null,
	disable_flg		char(1), // Y/N		
	primary key (rsvsrc_ix)
)
;
create unique index df_rsvsrc_i1 on min.df_rsvsrc(rsvsrc_cd)
;
create unique index df_rsvsrc_i2 on min.df_rsvsrc(rsvsrc_title)
;

create table  min.df_rsvmode
( 	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat 		varchar(50),
	rsvmode_ix 		numeric(18,0),
	rsvmode_cd 		varchar(15) not null,
	rsvmode_title 	varchar(50) not null,
	disable_flg		char(1), // Y/N		
	primary key (rsvmode_ix)
)
;
create unique index df_rsvmode_i1 on min.df_rsvmode(rsvmode_cd)
;
create unique index df_rsvmode_i2 on min.df_rsvmode(rsvmode_title)
;

create table min.df_usercb
// not for replication, user_ix is db specific
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
  	usercb_ix 		numeric(18,0),
	user_ix			numeric(18,0),
	cb_ac_ix			numeric(18,0),
	is_defa			char(1),
	primary key (usercb_ix),
)
;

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

create table min.df_guest_cmplnt
(	min_uid 			varchar(50),
 	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	min_udt 			datetime,
  	guest_cmplnt_ix 		numeric(18,0) not null,
	room_ix					numeric(18,0) ,
	cmplnt_dtm		timestamp,
  	cmplnt_title	varchar(250) ,
  	status		   varchar(50)NOT NULL ,
	from_dept_ix	numeric(18,0),
	to_dept_ix		numeric(18,0),
	notes				varchar(250),
	primary key (guest_cmplnt_ix)
)
;
grant all on min.df_guest_cmplnt to min_user
;

alter table min.df_guest_cmplnt add foreign key (room_ix )
			references min.df_room( room_ix ) ;

alter table min.df_guest_cmplnt add foreign key ( from_dept_ix )
			references min.df_py_codept( codept_ix ) ;


alter table min.df_guest_cmplnt add foreign key ( to_dept_ix )
			references min.df_py_codept( codept_ix ) ;


