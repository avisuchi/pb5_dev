//drop table min.ti_occu_hguest
//;
//drop table min.ti_occu
//;
//drop table min.tr_chrg_col
//;
//drop table min.tr_chrg
//;
//drop table min.ti_room_dt
//;
//drop table min.ti_rmtype_dt
//;
//drop table min.tr_rmbk_pos
//;
//drop table min.tr_rmbk_detl
//;
//drop table min.tr_rmbk
//;
//drop table min.tr_hguest_tabkopt
//;
//drop table min.tr_hguest_tabkdtl
//;
//drop table min.tr_hguest_tabk
//;
//drop table min.tr_hguest_room
//;
//drop table min.tr_hguest_splsrv
//;
//drop table min.tr_hguest_cgxf
//;
//drop table min.tr_hguest
//;
//drop table min.tr_curr_dt
//;
//

create table min.tr_curr_dt
(
	hotel_ix			numeric(18,0),
	curr_dt			date,
	curr_shift		numeric(2,0),
	primary key (hotel_ix)
)
;

create table min.tr_hguest
(
	min_uid			varchar(50),
	min_udt			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	min_ouid			varchar(50),
	min_oudt			datetime,

	hguest_ix		numeric(18,0),
	hguest_id		varchar(15),
	hotel_ix			numeric(18,0),
	hguest_type		char(1), // refer df_hguest_type 
	rmtype_ix		numeric(18,0),	

	hguest_title	varchar(50),
	cust_ix			numeric(18,0),
	prin_tag_ix		numeric(18,0),
	intr_tag_ix		numeric(18,0),
	local_tag_ix	numeric(18,0),
	intr_ac_ix		numeric(18,0),
	intr_post_type	char(1), // I,D
	setl_ac_ix		numeric(18,0),
	rtlist_ix		numeric(18,0), 
	disc_perc		numeric(6,2),
	rate_chg_appl	char(1), // Y/N whether room rate changes after checkin date will apply
	discontinued	char(1), // Y/N		
	
	ghist_ix			numeric(18,0),
	hguest_prefix	varchar(50),
	hguest_lname	varchar(50),
	hguest_mname	varchar(50),
	hguest_fname	varchar(50),
	class_ix			numeric(18,0),
	taxexm_ix		numeric(18,0),	
	mlplan_ix		numeric(18,0),	
	no_of_adult		numeric(2,0),
	no_of_youth		numeric(2,0),
	no_of_child		numeric(2,0),
	
	birth_dt				date,
	spouse_birth_dt	date,
	marriage_dt			date,
	tel_no			varchar(250),
	contact_person	varchar(50),
	designation		varchar(50),
	address			varchar(250),
	add_city			varchar(50),
	add_state		varchar(50),
	add_zip			varchar(50),
	add_ctry_ix		numeric(18,0),
	pp_no				varchar(50),
	pp_dt				date,
	pp_place			varchar(50),
	pp_exp_dt		date,
	visa_no			varchar(50),
	visa_dt			date,
	visa_exp_dt		date,
	visit_reason	varchar(100),
	port_in			varchar(50),
	port_out			varchar(50),
	nat_ctry_ix		numeric(18,0),
	arv_in_ctry_dt		date,
	dep_from_ctry_dt	date,
	pay_cgpost_ix		numeric(18,0),		
	ccard_no				varchar(50),
	ccard_exp_dt		date,
	spl_curry_ix		numeric(18,0),
	spl_cash_exrt		numeric(12,4),
	spl_exrt_notes		varchar(50),
	chkout_dtm			datetime,
	room_ix				numeric(18,0),
	chkin_dtm			datetime,
	chkout_uid			varchar(50),
	seeoff				varchar(50),
	arv_from				varchar(50),
	dep_to				varchar(50),
	visa_place			varchar(50),
	dom_empl				varchar(1),	
	cr_limit				numeric(12,2),
	bill_inst			varchar(250),					
	room_slno			numeric(5,0),
	rmbk_ix				numeric(12,0),
	grp_hguest_ix		numeric(12,0),
	hguest_search		varchar(15),
	co_name				varchar(50),
 	hold_auth			varchar(50),
	mlplan_rt			numeric(12,2),
	start_meal_slno 	smallint,
	mlplan_cushion		numeric(12,2),
	mlplan_rigidity 	char(1),
 	svchg_perc			numeric(10,2),
	spl_inst 		varchar(250),
	bnq_emp_ix 		numeric(18,0),
	primary key (hguest_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (bnq_emp_ix)	references min.df_py_emp (emp_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix),
	foreign key (cust_ix) references min.df_cust(cust_ix),
	foreign key (prin_tag_ix) references min.df_tag(tag_ix),
	foreign key (intr_tag_ix) references min.df_tag(tag_ix),
	foreign key (local_tag_ix) references min.df_tag(tag_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (intr_ac_ix) references min.df_ac(ac_ix),
	foreign key (setl_ac_ix) references min.df_ac(ac_ix),
	foreign key (class_ix) references min.df_class(class_ix),
	foreign key (taxexm_ix) references min.df_taxexm(taxexm_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix),
	foreign key (add_ctry_ix) references min.df_ctry(ctry_ix),
	foreign key (nat_ctry_ix) references min.df_ctry(ctry_ix),
	foreign key (pay_cgpost_ix) references min.df_cgpost(cgpost_ix),
	foreign key (spl_curry_ix) references min.df_curry(curry_ix)
)
;
create index tr_hguest_I1 on min.tr_hguest(discontinued, hguest_ix)
;
create index tr_hguest_I2 on min.tr_hguest(hguest_search)
;
create index tr_hguest_I3 on min.tr_hguest(grp_hguest_ix)
;
create index tr_hguest_I4 on min.tr_hguest(rmbk_ix)
;
create index tr_hguest_I5 on min.tr_hguest(chkin_dtm)
;



create table min.tr_hguest_cgxf
(
	hguest_ix		numeric(18,0),
	hguest_cgxf_ix	numeric(18,0),
	slno				numeric(4,0),

	cgtype_ix		numeric(18,0),
	to_hguest_ix	numeric(18,0), // null=self
	to_part_no		numeric(2,0),
	pos_ix				numeric(18,0),
	disc_perc			numeric(6,2),
	svchg_perc			numeric(6,2),
	min_uid				varchar(50),
	min_udt				datetime,
	primary key (hguest_cgxf_ix),
	foreign key (hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix)
)
;

create table min.tr_hguest_splsrv 
(
	hguest_ix		numeric(18,0),
	hguest_splsrv_ix	numeric(18,0),
	slno				numeric(4,0),

	splsrv_ix		numeric(18,0),
	notes				varchar(250),
	primary key (hguest_splsrv_ix),
	foreign key (hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (splsrv_ix) references min.df_splsrv(splsrv_ix)
)
;

create table min.tr_hguest_room 
(
	hguest_ix		numeric(18,0),
	hguest_room_ix	numeric(18,0),
	slno				numeric(4,0),
	latest_flg		char(1),	// Y/N, Y for last slno	(which is latest date)

	book_stat		char(2), // OK,CO
	room_ix			numeric(18,0), // null for checkout
	move_dtm			datetime,
	schd_dep_dtm	datetime,
	nights			numeric(3,0),	
	curry_ix			numeric(18,0),
	occu_ix			numeric(18,0),
	prmy_shar		char(1), // 1,2
	extra_bed		numeric(2,0),
	room_rate		numeric(10,2),
	charged_nights	numeric(3,0),
	rmtype_ix		numeric(18,0),
	min_uid			varchar(50),
	min_udt			datetime,
	mlplan_ix		numeric(18,0),	
	no_of_adult		numeric(2,0),
	no_of_youth		numeric(2,0),
	no_of_child		numeric(2,0),
	rtlist_ix		numeric(18,0), 
	disc_perc		numeric(6,2),
	rate_chg_appl	char(1), // Y/N whether room rate changes after checkin date will apply
	rmrt_detl_ix	numeric(18,0),
	chkin_id						numeric(12,0),
	chkin_slno					numeric(5,0),
	room_chrg_diff_amt		numeric(12,2),
	room_chrg_diff_reason	varchar(200),
	remarks			varchar(50),
	taxexm_ix		numeric(18,0),
	list_rate		numeric(12,2),
	disc_new_method			char(1),
	svchg_perc					numeric(6,2),
	exit_dtm						datetime,
	exit_day_slno				numeric(4,0),
	mlplan_rt					numeric(12,2),
	start_meal_slno 			smallint,
	mlplan_cushion				numeric(12,2),
	primary key (hguest_room_ix),
	foreign key (hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (room_ix) references min.df_room(room_ix),
	foreign key (curry_ix) references min.df_curry(curry_ix),
	foreign key (occu_ix) references min.df_occu(occu_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix),
	foreign key (taxexm_ix) references min.df_taxexm(taxexm_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (rmrt_detl_ix) references min.df_rmrt_detl(rmrt_detl_ix)
)
;

create index tr_hguest_room_I1 on min.tr_hguest_room(latest_flg, hguest_ix)
;
create index tr_hguest_room_I2 on min.tr_hguest_room(chkin_id)
;
create index tr_hguest_room_I3 on min.tr_hguest_room( exit_dtm )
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
		prvs_book_stat 	char(2),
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
		taxes_rt				numeric(12,2),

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

create index tr_hguest_tabk_dt on min.tr_hguest_tabk( for_dt )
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



create table min.tr_rmbk
(
	min_uid			varchar(50),
	min_udt			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	min_ouid			varchar(50),
	min_oudt			datetime,

	hotel_ix			numeric(18,0),
	rmbk_ix			numeric(18,0),
	rmbk_id			varchar(15),
	rmbk_dt			date,
	hguest_type		char(1),
	grp_hguest_ix	numeric(18,0),
	cust_ix			numeric(18,0),
	prin_tag_ix		numeric(18,0),
	intr_tag_ix		numeric(18,0),
	local_tag_ix	numeric(18,0),
	from_dtm			datetime,
	nights			numeric(3,0),
	xto_dtm			datetime,	
	to_dt				date,  // internal
	rtlist_ix		numeric(18,0),
	rmtype_ix		numeric(18,0),
	mlplan_ix		numeric(18,0),
	disc_perc		numeric(6,2),
	rate_chg_appl	char(1), // Y/N whether room rate changes after checkin date will apply
	remarks			varchar(250),
	rsvsrc_ix		numeric(18,0),
	rsvmode_ix		numeric(18,0),
	room_cgxf_grp	char(1), // Y/N whether room charges are to be posted to the group
	bill_inst		varchar(250),					
	co_name			varchar(50),
	svchg_perc		numeric(6,2),
	part_no 			numeric(2,0),
	guest_ix 		numeric( 18,0 ),
	primary key	(rmbk_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (grp_hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (cust_ix) references min.df_cust(cust_ix),
	foreign key (prin_tag_ix) references min.df_tag(tag_ix),
	foreign key (intr_tag_ix) references min.df_tag(tag_ix),
	foreign key (local_tag_ix) references min.df_tag(tag_ix),
	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
	foreign key (rmtype_ix) references min.df_rmtype(rmtype_ix),
	foreign key (mlplan_ix) references min.df_mlplan(mlplan_ix),
	foreign key (guest_ix) references min.df_guest( guest_ix )
)
;

create table min.tr_rmbk_detl
(
	rmbk_ix			numeric(18,0),
	hguest_ix		numeric(18,0),
	slno				numeric(4,0),
	schd_arv_dtm	datetime,
	schd_dep_dtm	datetime,
	nights			numeric(3,0),
	no_of_room		numeric(3,0),

	book_stat		char(2), // OK,WL,NA=notaccepted,XX=cancelled,**=other
	hguest_id		varchar(15),
	
	hguest_prefix	varchar(50),
	hguest_lname	varchar(50),
	hguest_mname	varchar(50),
	hguest_fname	varchar(50),
	no_of_adult		numeric(2,0),
	no_of_youth		numeric(2,0),
	no_of_child		numeric(2,0),
	pickup			varchar(50),
	remarks			varchar(250),
	curry_ix			numeric(18,0),
	occu_ix			numeric(18,0),
	prmy_shar		char(1),
	extra_bed		numeric(2),
	extra_adult		numeric(2),
	extra_child		numeric(2),
	extra_youth		numeric(2),
	room_rate		numeric(10,2),
	room_ix			numeric(18,0),
	chkin_dtm		datetime,
	prvs_book_stat char(2),
	primary key (hguest_ix),
	foreign key (rmbk_ix) references min.tr_rmbk(rmbk_ix),
	foreign key (curry_ix) references min.df_curry(curry_ix),
	foreign key (occu_ix) references min.df_occu(occu_ix),
	foreign key (room_ix) references min.df_room(room_ix)
)
;
create unique index tr_rmbk_detl_I1 on min.tr_rmbk_detl(hguest_ix)
;

create table min.tr_rmbk_pos
(	rmbk_ix 			numeric(18,0),
	rmbk_pos_ix 	numeric(18,0),
	slno 				numeric(4,0),
   pos_ix 			numeric(18,0),
	disc_perc		numeric(6,2),
	cgtype_ix 			numeric(18,0),
	svchg_perc			numeric(6,2),
	part_no				numeric(2,0),
	cgxf_grp				char(1),
	primary key (rmbk_pos_ix),
	foreign key (rmbk_ix) references min.tr_rmbk(rmbk_ix),
	foreign key (pos_ix) references min.df_pos(pos_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix)
)
;

create table min.ti_rmtype_dt
(
	parent_ix		numeric(18,0),
	for_dt			date,
	rmtype_ix		numeric(18,0),
	hotel_ix			numeric(18,0),
	no_of_room		numeric(4,0),
	book_stat		char(2),
	schd_arv_dtm	datetime,
	schd_dep_dtm	datetime,
	slno 				numeric(5,0),
	primary key (parent_ix, for_dt)
)		
;
create index ti_rmtype_dt_I1 on min.ti_rmtype_dt(for_dt)
;
create table min.ti_room_dt
(
	parent_ix		numeric(18,0),
	for_dt			date,
	chkin_flg		char(1),
	room_ix			numeric(18,0),
	rmtype_ix		numeric(18,0),
	hotel_ix			numeric(18,0),
	no_of_adult		numeric(2,0),
	no_of_youth		numeric(2,0),
	no_of_child		numeric(2,0),
	no_of_person	numeric(2,0),
	book_stat		char(2),
	schd_arv_dtm	datetime,
	schd_dep_dtm	datetime,
	slno 				numeric(5,0),
	primary key (parent_ix, for_dt)
)		
;
create index ti_room_dt_I1 on min.ti_room_dt(for_dt)
;


create table min.tr_chrg
(
	min_uid			varchar(50),
	min_udt			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	min_ouid			varchar(50),
	min_oudt			datetime,

	chrg_ix			numeric(18,0),
	chrg_dt			date,
	ref_no			varchar(15),
	void_flg			char(1), // Y/N
	ecr_no			varchar(50),
	
	hotel_ix			numeric(18,0),
	co_ix				numeric(18,0),
	site_ix			numeric(18,0),	
	cgpost_ix		numeric(18,0),
	pb_ix				numeric(18,0),
	shift				numeric(1,0),
	
	orig_hguest_ix	numeric(18,0),
	hguest_ix		numeric(18,0),
	part_no			numeric(2,0),
	hguest_ac_ix	numeric(18,0),
	post_type		char(1), // I,D

	drcr				char(1),
	curry_ix			numeric(18,0),
	curry_amt		numeric(16,2),
	disc_perc		numeric(6,2),
	curry_disc_amt	numeric(16,2),
	curry_ex_amt	numeric(16,2), 
	orig_exrt		numeric(12,4), 
	orig_chrg_amt	numeric(12,2),
	setl_exrt		numeric(12,4),
	setl_chrg_amt	numeric(12,2),
	setl_flg			char(1), // Y/N
	
	payment_type 	char(1),
	ccard_no			varchar(50),
	ccard_exp_dt	date,
	remarks			varchar(250),
	fa_ix				numeric(18,0), // no foreign key to be given (it will cause posting to fail)
	setl_id			numeric(18,0),
	round_flg		numeric(4,2),
	bill_ix			numeric(18,0),
	void_reason		varchar(200),
	room_slno		numeric(5,0),
	orig_hguest_stat	varchar(10),
	setl_dt			date,
	entry_type  	varchar(10),
	plan_amt 		numeric(12,2),
	cgtype_ix 		numeric(18,0),
	svchg_perc 		numeric(6,2),
	sales_amt		numeric(12,2),

	primary key (chrg_ix),
	foreign key (co_ix) references min.df_co(co_ix),
	foreign key (hotel_ix) references min.df_hotel(hotel_ix),
	foreign key (site_ix) references min.df_site(site_ix),
	foreign key (cgpost_ix) references min.df_cgpost(cgpost_ix),
	foreign key (pb_ix) references min.df_pb(pb_ix),
	foreign key (hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (curry_ix) references min.df_curry(curry_ix),
	foreign key (hguest_ac_ix) references min.df_ac(ac_ix),
	foreign key (orig_hguest_ix) references min.tr_hguest(hguest_ix),
	foreign key (cgtype_ix) references min.df_cgtype(cgtype_ix)
)
;
create index tr_chrg_I1 on min.tr_chrg(hguest_ix)
;
create index tr_chrg_I2 on min.tr_chrg(orig_hguest_ix)
;
create index tr_chrg_I3 on min.tr_chrg(bill_ix) // index reqd. during void-ing of bill
;
create index tr_chrg_I4 on min.tr_chrg( chrg_dt )
;
create index tr_chrg_I5 on min.tr_chrg(setl_flg, chrg_ix)
;
create index tr_chrg_I6 on min.tr_chrg(orig_hguest_stat)
;

create table min.tr_chrg_col
(
	chrg_ix			numeric(18,0),
	chrg_col_ix		numeric(18,0),
	slno				numeric(4,0),

	tax_ix			numeric(18,0), // may be null
	col_ac_ix		numeric(18,0),
	drcr				char(1),
	curry_amt		numeric(18,4), 
	chrg_amt			numeric(12,2),
	post_type		char(1), // I,D
	primary key (chrg_col_ix),
	foreign key (chrg_ix) references min.tr_chrg(chrg_ix),
	foreign key (tax_ix) references min.df_tax(tax_ix),
	foreign key (col_ac_ix) references min.df_ac(ac_ix)
)
;

create table min.ti_occu
(	occu_ix				numeric(18,0),
	room_ix				numeric(12,0),
	hotel_ix				numeric(12,0),
	occu_dt				date,			

	d_up_cnt 			numeric(5,0) default 0,
	d_pb_cnt 			numeric(5,0) default 0,
	d_free_cnt 			numeric(5,0) default 0,
	d_vact_cnt 			numeric(5,0) default 0,
	d_sold_cnt 			numeric(5,0) default 0,
	d_day_sale_cnt 	numeric(5,0) default 0,
	d_dbl_sale_cnt		numeric(5,0) default 0,
	d_chrg_pax 			numeric(5,0) default 0,
	d_chrg_forgn_pax 	numeric(5,0) default 0,
	d_sales_amt 		numeric(12,2) default 0,
	d_chrg_amt 			numeric(12,2) default 0,
	primary key 		(occu_ix)
)
;
create index ti_occu_I1 on min.ti_occu(occu_dt)
;


create table min.ti_occu_hguest
(	occu_hguest_ix		numeric(18,0),
	room_ix				numeric(12,0),
	hotel_ix				numeric(12,0),
	occu_dt				date,
	hguest_ix			numeric(12,0),
	pax					numeric(2,0),
	sales_amt			numeric(12,2),
	primary key 		(occu_hguest_ix)
)
;
create index ti_occu_hguest_I1 on min.ti_occu_hguest(occu_dt)
;



