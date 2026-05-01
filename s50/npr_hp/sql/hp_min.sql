 
drop table min.tr_hire_detl
;
drop table min.tr_hire_cust_detl
;
drop table min.tr_hire
;
drop table min.df_inex
;
drop table min.df_veh_type
;
drop table min.df_cust
;
drop table min.tr_pend_detl
;
drop table "min"."tr_pend"
;
drop table  "min"."df_stage"
;
drop table "min"."tr_fa"
;
drop table "min"."tr_fa_detl"
;
drop table "min"."df_ac"
;
drop table "min"."df_pb"
;


//AC Head
CREATE TABLE "min"."df_ac"
(	"min_uid" 		varchar(50) NOT NULL DEFAULT current user,
	"min_mid" 		varchar(50)  ,
	"min_stat" 		varchar(50)  ,
	"ac_ix" 			numeric(18,0) NOT NULL ,
	"ac_cd" 			varchar(20)  ,	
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
	"acsl_gr_ix"		numeric(18,0)  ,
	"hire_ix"		numeric(18,0)  ,
	PRIMARY KEY ("ac_ix"),
	FOREIGN KEY "company_ix" ("co_ix") REFERENCES "min"."df_co" ON DELETE  RESTRICT,
	FOREIGN KEY "hire_ix" ("hire_ix") REFERENCES "min"."tr_hire" ON DELETE  RESTRICT,
	FOREIGN KEY "acsl_gr_ix" ("acsl_gr_ix") REFERENCES "min"."df_acsl_gr" ON DELETE  RESTRICT
);

create unique index ac_cd on min.df_ac(ac_cd, co_ix)
;
grant all on min.df_ac to min_user ;

//prime book
CREATE TABLE "min"."df_pb"
(	"min_uid" 		varchar(50) NOT NULL DEFAULT current user,
	"min_mid" 		varchar(50)  ,
	"min_stat" 		varchar(50)  ,
	"pb_ix" 			numeric(18,0) NOT NULL ,
	"pb_cd" 			varchar(15)  ,
	"pb_title" 		varchar(50) NOT NULL ,
	"pb_type" 		varchar(10)  ,
	"ac_ix" 			numeric(18,0)  ,
	"dir_entry" 	varchar(3)  ,
	"notes" 			varchar(500),
	PRIMARY KEY ("pb_ix"),
	foreign key pbac_ix (ac_ix)	references min.df_ac (ac_ix)
	);
 create unique index "pb_code" on min.df_pb("pb_cd");

 create unique index "pb_title" on min.df_pb("pb_title");

grant all on "min"."df_pb" to min_user
;

//Area master

create table "min"."df_area"
(	min_uid			varchar(50) not null default current user,
   min_mid        varchar(50),
   min_stat       varchar(50),
	area_ix	 		numeric(18,0),
	area_cd 	 		varchar(50),
	area_title    	varchar(100),	
	notes	 	varchar(200),
   unique ("area_cd"),
	primary key (area_ix)	  
)
;

grant all on "min"."df_area" to min_user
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
	area_ix			numeric(18,0),
   unique ("cust_cd"),
   foreign key cust_area_ix (area_ix)	references min.df_area (area_ix),
	primary key (cust_ix)	  
)
;
grant all on "min"."df_cust" to min_user
;

//Dealer master

create table "min"."df_dealer"
(	min_uid			varchar(50) not null default current user,
   min_mid        varchar(50),
   min_stat       varchar(50),
	dealer_ix	 		numeric(18,0),
	dealer_cd 	 		varchar(50),
	dealer_title    	varchar(100),
	address	 	varchar(200),	 
	notes	 	varchar(200),
   unique ("dealer_cd"),
	primary key (dealer_ix)	  
)
;

grant all on "min"."df_dealer" to min_user
;



//Vehicle Type Info

create table "min"."df_veh_type"
(	min_uid			varchar(50) not null default current user,
  	min_mid       	varchar(50),
  	min_stat      	varchar(50),
	veh_type_ix		numeric(18,0),
	veh_cd	 		varchar(50),
	veh_title    	varchar(100),
	notes				varchar(200),
	primary key 	(veh_type_ix),
   unique("veh_cd")	 
	);
grant all on "min"."df_veh_type" to min_user;

//Type of rcv/pay

create table "min"."df_inex"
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
	inex_type		varchar(10),
	unique("inex_cd"),
	primary key (inex_ix) 
	);

grant all on "min"."df_inex" to min_user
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
	reterm_hire_ix		numeric(18,0),
	primary key (hire_ix),
	foreign key hire_co_ix (co_ix)	references min.df_co (co_ix),
	foreign key hire_delr_ix (dealer_ix)	references min.df_dealer (dealer_ix),
	foreign key reterm_hire_ix (hire_ix)	references min.tr_hire (hire_ix),
	foreign key hire_veh_type_ix (veh_type_ix)	references min.df_veh_type (veh_type_ix)
	);

grant all on "min"."tr_hire" to min_user;

create unique index reterm_hire_ix on min.tr_hire(reterm_hire_ix);


create table "min"."tr_hire_cust_detl"
(	hire_cust_detl_ix		numeric(18,0),
	hire_ix					numeric(18,0),
	slno						numeric(5,0),						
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


//Recievable,Payable

create table "min"."tr_hire_detl"
(	hire_detl_ix	numeric(18,0),
	hire_ix			numeric(18,0),		
	rp_date			date,	
	slno				numeric(5,0),
	hire_adj_id			numeric(18,0),
	inex_ix				numeric(18,0),
	amt				numeric(15,2),
	trans_type			varchar(10),
	particular				varchar(100),
	primary key (hire_detl_ix),
	foreign key hrdt_hire_ix (hire_ix)	references min.tr_hire (hire_ix),
	foreign key hrdt_inex_ix (inex_ix)	references min.df_inex (inex_ix)
);

grant all on "min"."tr_hire_detl" to min_user ;




//Stage Info



create table "min"."df_stage"
	(
	stage_ix	numeric(18,0),
	code 		 varchar(10),
	slno		 numeric(5,0),
	title    	 varchar(50),
	primary key (stage_ix)	 
	);
grant all on "min"."df_stage" to min_user;


//Pending Suit


create table "min"."tr_pend"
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
	foreign key pend_hire_ix (hire_ix)	references min.tr_hire (hire_ix),
	foreign key pend_co_ix (co_ix)	references min.df_co (co_ix)
	);

grant all on "min"."tr_pend" to min_user;

//pending stage detl



create table "min"."tr_pend_detl"
	(
	pend_ix		numeric(18,0),
	pend_detl_ix	numeric(18,0),
	slno		numeric(5,0),
	stage_ix	numeric(18,0),
	stage_stat	varchar(10),
	narration	varchar(200),
	primary key (pend_detl_ix),
	foreign key pend_ix (pend_ix)	references min.tr_pend (pend_ix),
	foreign key pend_stage_ix (stage_ix)	references min.df_stage (stage_ix)
	);

grant all on "min"."tr_pend_detl" to min_user;

// Fa

CREATE TABLE "min"."tr_fa"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "fa_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(15)  ,
                     "fa_date" date NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "acyear_ix" numeric(18,0)
              , PRIMARY KEY ("fa_ix")
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "prime_book_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT       	
       );

grant all on "min"."tr_fa" to min_user;
 
//Fa _detl
 
CREATE TABLE "min"."tr_fa_detl"
                      ("fa_ix" numeric(18,0) NOT NULL ,
                     "fa_detl_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "drcr" char(1) NOT NULL ,
                     "amt" numeric(15,2) NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "cq_no" varchar(20)  ,
                     "cq_clg_dt" date  ,
                     "cost_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(5,0),
		     "hire_adj_id"	numeric(18,0),	
		     "inex_ix"	numeric(18,0),
		     "hire_ix"  numeric(18,0)			
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cost_centre_ix" ("cost_ix"
       ) REFERENCES "min"."df_cost"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT       
       , FOREIGN KEY "inex_ix" ("inex_ix"
       ) REFERENCES "min"."df_inex"
       ON DELETE  RESTRICT
       , FOREIGN KEY "hire_ix" ("hire_ix"
       ) REFERENCES "min"."tr_hire"
       ON DELETE  RESTRICT			
       );
 
grant all on "min"."tr_fa_detl" to min_user;

//View for hire adj id

drop view min.vdf_hire_adjid;

create view min.vdf_hire_adjid(co_ix,hire_ix,inex_ix,hire_adj_id,doc_no,doc_dt,amt,seq) as
	(
	select  co_ix,hm.hire_ix,inex_ix,hire_adj_id,hire_no,rp_date,amt ,'1'
		from min.tr_hire hm key join min.tr_hire_detl hd
	union all
	select co_ix,fd.hire_ix,fd.inex_ix,fd.hire_adj_id,ref_no,fa_date,fd.amt,'9'
		from min.tr_fa fm,min.tr_fa_detl fd
		where (fd.hire_adj_id is not null) and
		      (fd.fa_ix = fm.fa_ix)		
	);

grant all on min.vdf_hire_adjid to min_user;

//View for refresh hire

create view  "min"."vtr_hire"
(	
	co_ix		,			
	hire_ix		,		
	hire_no		,		
	veh_code 	,		
	veh_type_ix	,	
	veh_no		,		
	eng_no		,		
	chas_no		,		
	ins_with 	,			
	model		,			
	dealer_ix 	,			
	dd_rem		,		
	od_note		,			
	bank_1		,	
	bank_rest	,	
	prnc		,	
	hire_date	,	
	hire_type	,	
	hire_num	,	
	tot_rec		,	
	tot_pay		,	
	agr_date	,	
	hire_stat	,	
	hire_flg	,		
	ins_amt		,	
	int_amt		,	
	narration	,	
	reterm_hire_ix	)
as
(select co_ix		,			
	hire_ix		,		
	hire_no		,		
	veh_code 	,		
	veh_type_ix	,	
	veh_no		,		
	eng_no		,		
	chas_no		,		
	ins_with 	,			
	model		,			
	dealer_ix 	,			
	dd_rem		,		
	od_note		,			
	bank_1		,	
	bank_rest	,	
	prnc		,	
	hire_date	,	
	hire_type	,	
	hire_num	,	
	tot_rec		,	
	tot_pay		,	
	agr_date	,	
	hire_stat	,	
	hire_flg	,		
	ins_amt		,	
	int_amt		,	
	narration	,	
	reterm_hire_ix	 from min.tr_hire o
where not exists 
	(select null from min.tr_hire  i where 
	o.hire_ix = i.reterm_hire_ix)
);

grant all on min.vtr_hire to min_user;

//Temporary table for rcvable rcved

create table min.tmp_hire_outstnd
	(session_id numeric(18,0),
	 co_ix 		numeric(18,0) ,
	 hire_ix 	numeric(18,0) ,
	 inex_ix 	numeric(18,0),
	 hire_adj_id 	numeric(18,0) ,
	 doc_no 	varchar(50) ,
 	 doc_dt 	date ,
	 amt 		numeric(12,2),
	 seq 		numeric(5,0)) ;

grant all on min.tmp_hire_outstnd to min_user;


create table min.tmp_hire_outstnd
	(session_id numeric(18,0),
	 co_ix 		numeric(18,0) ,
	 hire_ix 	numeric(18,0) ,
	 inex_ix 	numeric(18,0),
	 hire_adj_id 	numeric(18,0) ,
	 hire_no 	varchar(50) ,
 	 rcvl_dt 	date ,
	 rcvd_dt	date ,
	 rcvd_amt	numeric(12,2),
	 amt 		numeric(12,2),
	 seq 		numeric(5,0)) ;

grant all on min.tmp_hire_outstnd to min_user;




	



