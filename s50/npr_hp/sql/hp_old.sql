drop table min.tr_hire_detl
;
drop table min.tr_hire_cust_detl
;
drop table min.tr_hire
;
drop table min.tr_fvch
;
drop table min.df_in_ex
;
drop table min.df_veh_type
;
drop table min.df_cust
;

//customer master

create table "min"."df_cust"
(	min_uid			varchar(50) not null default current user,
   min_mid        varchar(50),
   min_stat       varchar(50),
	cust_ix	 		numeric(18,0),
	cust_cd 	 		varchar(50),
	cust_title    	varchar(100),
	off_address	 	varchar(200),	 
	res_address	 	varchar(200), 
	area_code	 	varchar(50),
	primary key (cust_ix)	  
)
;

grant all on "min"."df_cust" to min_user
;

//FA Voucher

create table "min"."tr_fvch"
(	min_uid			varchar(50) not null default current user,
   min_mid       	varchar(50),
   min_stat      	varchar(50),
	fvch_ix			numeric(18,0),
	co_ix		 		numeric(18,0),
	pb_ix		 		numeric(18,0),
	ac_ix				numeric(18,0),
	rec_type 		varchar(50),
	fa_date			date,
	doc_no			varchar(50),
	key_ext			numeric(18,0),
  	amt_post			numeric(15,2),
	narration		varchar(100),
	item_rec			varchar(50),
	primary key (fvch_ix),
	foreign key fvch_co_ix (co_ix)	references min.df_co (co_ix),
	foreign key fvch_pb_ix (pb_ix)	references min.df_pb (pb_ix),
	foreign key fvch_ac_ix (ac_ix)	references min.df_ac (ac_ix)
);

grant all on "min"."tr_fvch" to min_user;

//Vehicle Type Info

create table "min"."df_veh_type"
(	min_uid			varchar(50) not null default current user,
   min_mid       	varchar(50),
   min_stat      	varchar(50),
	veh_type_ix		numeric(18,0),
	veh_cd	 		varchar(50),
	veh_title    	varchar(100),
	notes				varchar(200),
	primary key 	(veh_type_ix)	 
	);
grant all on "min"."df_veh_type" to min_user;

//Type of rcv/pay

create table "min"."df_in_ex"
(	min_uid				varchar(50) not null default current user,
   min_mid        	varchar(50),
   min_stat       	varchar(50),
	in_ex_ix				numeric(18,0),
	in_ex_cd		 		varchar(50),
	in_ex_title			varchar(100),
	use_hire_chgs		varchar(10),
	use_tot_rec	 		varchar(10),
	use_hire_ac	 		varchar(10),
	use_fa_ac_code		varchar(10),
	primary key (in_ex_ix) 
	);

grant all on "min"."df_in_ex" to min_user
;

//Purch master

create table "min"."tr_hire"
(	min_uid			varchar(50) not null default current user,
   min_mid        varchar(50),
   min_stat       varchar(50),
	co_ix				numeric(18,0),
	hire_ix			numeric(18,0),
	hire_no			varchar(50),
	veh_code 		varchar(50),
	veh_type_ix		numeric(18,0),
	veh_no			varchar(50),
	eng_no			varchar(50),
	chas_no			varchar(50),
	ins_with			varchar(50),
	model				varchar(50),
	del_cd			varchar(50),
	dd_rem			varchar(50),
	od_note			varchar(50),
	bank_1			numeric(15,2),
	bank_rest		numeric(15,2),
	prnc				numeric(15,2),
	hire_date		date,
	hire_type		varchar(50),
	hire_num			numeric(18,0),
	tot_rec			numeric(15,2),
	tot_pay			numeric(15,2),
	agr_date			date,
	hire_stat		varchar(50),
	hire_flg			varchar(50),
	ins_amt			numeric(15,2),
	int_amt			numeric(15,2),
	short_rec		varchar(50),
	long_rec			varchar(500),
	primary key (hire_ix),
	foreign key hire_co_ix (co_ix)	references min.df_co (co_ix),
	foreign key hire_veh_type_ix (veh_type_ix)	references min.df_veh_type (veh_type_ix)
	);

grant all on "min"."tr_hire" to min_user;


create table "min"."tr_hire_cust_detl"
(	hire_cust_detl_ix		numeric(18,0),
	hire_ix					numeric(18,0),
	cust_ix					numeric(18,0),
	cust_type				varchar(10),
	primary key (hire_cust_detl_ix),
	foreign key hire_cudt_ix (hire_ix)	references min.tr_hire (hire_ix),
	foreign key hire_cust_ix (cust_ix)	references min.df_cust (cust_ix)
);

create unique index cust_type on min.tr_hire_cust_detl (hire_ix, cust_ix, cust_type)
;
grant all on "min"."tr_hire_cust_detl" to min_user
;

//instalment receivable

create table "min"."tr_hire_detl"
(	hire_detl_ix	numeric(18,0),
	hire_ix			numeric(18,0),
	co_ix				numeric(18,0),
	pb_ix				numeric(18,0),
	rcv_date			date,
	doc_no			varchar(50),
	key_ext			numeric(18,0),
	slno				numeric(18,0),
	hire_no			varchar(10),
	exp_code			varchar(10),
	tran_code		varchar(10),
	amt				numeric(15,2),
	part				varchar(10),
	primary key (hire_detl_ix),
	foreign key hrdt_co_ix (co_ix)	references min.df_co (co_ix),
	foreign key hrdt_pb_ix (pb_ix)	references min.df_pb (pb_ix),
	foreign key hrdt_hire_ix (hire_ix)	references min.tr_hire (hire_ix)
);

grant all on "min"."tr_hire_detl" to min_user
;

////Pending Suit
//
//create table "min"."df_pend"
//(	min_uid			varchar(50) not null default current user,
//   min_mid        varchar(50),
//   min_stat       varchar(50),
//	co_ix				numeric(18,0),
//	pend_ix		 	numeric(18,0),
//	suit_date	 	varchar(8),
//	rec_date	 		varchar(8),
//	repr_name1		varchar(50),
//	repr_name2	 	varchar(50),
//	pend_part1	 	varchar(50),
//	pend_part2	 	varchar(50),
//	pend_part3	 	varchar(50),
//	pend_conf	 	varchar(10),
//	pend_setl	 	varchar(10),
//	pend_sol_name	varchar(30),
//	stage1		 	varchar(10),
//	stage2		 	varchar(10),
//	stage3		 	varchar(10),
// 	stage4		 	varchar(10),
//	stage5		 	varchar(10),
//	stage6		 	varchar(10),
//	stage7		 	varchar(10),
//	stage8		 	varchar(10),
//	stage9		 	varchar(10),
//	primary key		(pend_ix)
//	);
//
//grant all on "minold"."xf_pend" to min_user
//;
//
////Stage Info
//
//create table "minold"."xf_stage"
//	(code 		 varchar(10),
//	 title    	 varchar(50)	 
//	);
//
//grant all on "minold"."xf_stage" to min_user
//;