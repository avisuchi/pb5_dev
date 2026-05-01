
//drop table minold.tr_hire_detl
//; this table changes to  two table for receivable and payable
 
drop table minold.tr_hire_rcv_detl
;
drop table minold.tr_hire_pay_detl
;
drop table minold.tr_hire_cust_detl
;
drop table minold.tr_hire
;
drop table minold.tr_fvch
;
drop table minold.df_inex
;
drop table minold.df_veh_type
;
drop table minold.df_cust
;
drop table minold.df_ac
;
drop table minold.df_pb
;
drop table minold.df_co
;

CREATE TABLE "minold"."df_co"
(	"min_uid"		varchar(50) NOT NULL DEFAULT current user,
   "min_mid" 		varchar(50)  ,
   "min_stat" 		varchar(50)  ,
   "co_ix" 			numeric(18,0) NOT NULL ,
   "co_cd" 			varchar(15)  ,
   "co_title" 		varchar(50) NOT NULL ,
   "address" 		varchar(200)  ,
   "notes" 			varchar(500)  ,
   "itax" 			varchar(50)  ,
   "stax" 			varchar(200),
	PRIMARY KEY ("co_ix")
);
 
CREATE UNIQUE INDEX "df_co unique (co_cd)" ON "minold"."df_co" ("co_cd" )
;
CREATE UNIQUE INDEX "df_co unique (co_title)" ON "minold"."df_co" ("co_title" )
;
grant all on minold.df_co to min_user
;

CREATE TABLE "minold"."df_ac"
(	"min_uid" 		varchar(50) NOT NULL DEFAULT current user,
	"min_mid" 		varchar(50)  ,
	"min_stat" 		varchar(50)  ,
	"ac_ix" 			numeric(18,0) NOT NULL ,
	"gl_cd" 			varchar(15)  ,
	"sl_cd" 			varchar(20),
	"ac_title" 		varchar(50) NOT NULL ,
	"address" 		varchar(200)  ,
	"phone" 			varchar(50)  ,
	"fax" 			varchar(50)  ,
	"itax" 			varchar(50)  ,
	"stax" 			varchar(200)  ,
	"ac_type" 		char(10)  ,
	"co_ix" 			numeric(18,0)  ,
	"print_pos" 	numeric(8,4)  ,
	"notes" 			varchar(500)  ,
	PRIMARY KEY ("ac_ix"),
	FOREIGN KEY "company_ix" ("co_ix") REFERENCES "minold"."df_co" ON DELETE  RESTRICT
);

create unique index gl_sl_co on minold.df_ac(gl_cd, sl_cd, co_ix)
;

CREATE TABLE "minold"."df_pb"
(	"min_uid" 		varchar(50) NOT NULL DEFAULT current user,
	"min_mid" 		varchar(50)  ,
	"min_stat" 		varchar(50)  ,
	"pb_ix" 			numeric(18,0) NOT NULL ,
	"pb_cd" 			varchar(15)  ,
	"pb_title" 		varchar(50) NOT NULL ,
	"pb_type" 		varchar(10)  ,
	"ac_ix" 			numeric(18,0)  ,
	"co_ix" 			numeric(18,0),
	"dir_entry" 	varchar(3)  ,
	"notes" 			varchar(500),
	PRIMARY KEY ("pb_ix"),
	foreign key pbco_ix (co_ix)	references minold.df_co (co_ix),
	foreign key pbac_ix (ac_ix)	references minold.df_ac (ac_ix)
	);
 
//CREATE UNIQUE INDEX "df_pb unique (pb_cd)" ON "minold"."df_pb" ("pb_cd" );

//CREATE UNIQUE INDEX "df_pb unique (pb_title)" ON "minold"."df_pb" ("pb_title" );


grant all on "minold"."df_pb" to min_user
;

//customer master

create table "minold"."df_cust"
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

grant all on "minold"."df_cust" to min_user
;

//FA Voucher

create table "minold"."tr_fvch"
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
	foreign key fvch_co_ix (co_ix)	references minold.df_co (co_ix),
	foreign key fvch_pb_ix (pb_ix)	references minold.df_pb (pb_ix),
	foreign key fvch_ac_ix (ac_ix)	references minold.df_ac (ac_ix)
);

grant all on "minold"."tr_fvch" to min_user;

//Vehicle Type Info

create table "minold"."df_veh_type"
(	min_uid			varchar(50) not null default current user,
  	min_mid       	varchar(50),
  	min_stat      	varchar(50),
	veh_type_ix		numeric(18,0),
	veh_cd	 		varchar(50),
	veh_title    	varchar(100),
	notes				varchar(200),
	primary key 	(veh_type_ix)	 
	);
grant all on "minold"."df_veh_type" to min_user;

//Type of rcv/pay

create table "minold"."df_inex"
(	min_uid				varchar(50) not null default current user,
  	min_mid        	varchar(50),
  	min_stat       	varchar(50),
	inex_ix				numeric(18,0),
	inex_cd		 		varchar(50),
	inex_title			varchar(100),
	use_hire_chgs		varchar(10),
	use_tot_rec	 		varchar(10),
	use_hire_ac	 		varchar(10),
	use_fa_ac_code		varchar(10),
	primary key (inex_ix) 
	);

grant all on "minold"."df_inex" to min_user
;

//Purch master

create table "minold"."tr_hire"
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
	dealer_ix			numeric(18,0),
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
	narration		varchar(500),
	primary key (hire_ix),
	foreign key hire_co_ix (co_ix)	references minold.df_co (co_ix),
	foreign key hire_delr_ix (dealer_ix)	references minold.df_cust (cust_ix),
	foreign key hire_veh_type_ix (veh_type_ix)	references minold.df_veh_type (veh_type_ix)
	);

grant all on "minold"."tr_hire" to min_user;


create table "minold"."tr_hire_cust_detl"
(	hire_cust_detl_ix		numeric(18,0),
	hire_ix					numeric(18,0),
	slno						numeric(5,0),						
	cust_ix					numeric(18,0),
	cust_type				varchar(10),
	primary key (hire_cust_detl_ix),
	foreign key hire_cudt_ix (hire_ix)	references minold.tr_hire (hire_ix),
	foreign key hire_cust_ix (cust_ix)	references minold.df_cust (cust_ix)
);

create unique index cust_type on minold.tr_hire_cust_detl (hire_ix, cust_ix, cust_type)
;
grant all on "minold"."tr_hire_cust_detl" to min_user
;

//instalment receivable/payable changes to two table
/*
create table "minold"."tr_hire_detl"
(	hire_detl_ix	numeric(18,0),
	hire_ix			numeric(18,0),
	pb_ix				numeric(18,0),	
	rcv_date			date,
	doc_no			varchar(50),
	key_ext			numeric(18,0),
	slno				numeric(18,0),	
	inex_ix			numeric(18,0),
	tran_code		varchar(10),
	amt				numeric(15,2),
	part				varchar(10),
	primary key (hire_detl_ix),
	foreign key hrdt_hire_ix (hire_ix)	references minold.tr_hire (hire_ix),
	foreign key hire_pb_ix (pb_ix)	references minold.df_pb (pb_ix),
	foreign key hire_inex_ix (inex_ix)	references minold.df_inex (inex_ix)
);

grant all on "minold"."tr_hire_detl" to min_user ;
*/
//Recievable

create table "minold"."tr_hire_rcv_detl"
(	hire_rcv_detl_ix	numeric(18,0),
	hire_ix			numeric(18,0),		
	rcv_date			date,	
	slno				numeric(5,0),	
	amt				numeric(15,2),
	particular				varchar(100),
	primary key (hire_rcv_detl_ix),
	foreign key hrdt_hire_ix (hire_ix)	references minold.tr_hire (hire_ix)
);

grant all on "minold"."tr_hire_rcv_detl" to min_user ;

//Payable

create table "minold"."tr_hire_pay_detl"
(	hire_pay_detl_ix	numeric(18,0),
	hire_ix			numeric(18,0),		
	pay_date			date,	
	slno				numeric(5,0),	
	amt				numeric(15,2),
	particular				varchar(100),
	primary key (hire_pay_detl_ix),
	foreign key hrdt_hire_ix (hire_ix)	references minold.tr_hire (hire_ix)
);

grant all on "minold"."tr_hire_pay_detl" to min_user ;


//Stage Info

drop table  "minold"."df_stage";

create table "minold"."df_stage"
	(
	stage_ix	numeric(18,0),
	code 		 varchar(10),
	title    	 varchar(50),
	primary key (stage_ix)	 
	);
grant all on "minold"."df_stage" to min_user;
;

//Pending Suit
drop table "minold"."tr_pend";

create table "minold"."tr_pend"
	(min_uid	varchar(50) not null default current user,
   	min_mid        	varchar(50),
   	min_stat       	varchar(50),
	pend_ix		numeric(18,0),
	co_ix		numeric(18,0),
	pend_code 	 varchar(10),
	hire_ix		 numeric(18,0),
	suit_date	 date,
	rec_date	 date,
	repr_name1	 varchar(50),
	repr_name2	 varchar(50),
	Particular	 varchar(300),	
	pend_conf	 varchar(10),
	pend_setl	 varchar(10),
	pend_sol_name	 varchar(50),
	primary key (pend_ix),
	foreign key pend_hire_ix (hire_ix)	references minold.tr_hire (hire_ix),
	foreign key pend_co_ix (co_ix)	references minold.df_co (co_ix)
	);

grant all on "minold"."tr_pend" to min_user;

//pending stage detl

drop table minold.tr_pend_detl;

create table "minold"."tr_pend_detl"
	(
	pend_ix		numeric(18,0),
	pend_detl_ix	numeric(18,0),
	slno		numeric(5,0),
	stage_ix	numeric(18,0),
	stage_stat	varchar(10),
	narration	varchar(200),
	primary key (pend_detl_ix),
	foreign key pend_ix (pend_ix)	references minold.tr_pend (pend_ix),
	foreign key pend_stage_ix (stage_ix)	references minold.df_stage (stage_ix)
	);

grant all on "minold"."tr_pend_detl" to min_user;


	



