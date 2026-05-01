//SQL for factory 

//drop table "min"."tr_excise_inv_detl";
//drop table "min"."tr_excise_inv"; 
//drop table "min"."tr_garden_inv_detl";
//drop table "min"."tr_garden_inv";
//drop table "min"."tr_tea_packed";
//drop table "min"."tr_prod_drier";
//drop table "min"."tr_leaf_balance";
//drop table "min"."tr_leaf_sale";
//drop table "min"."tr_leaf_pluck";
//drop table "min"."df_cust";
//drop table "min"."df_grade";



//Tea grade

CREATE TABLE "min"."df_grade"
               (
		"grade_ix" 		numeric(18,0) NOT NULL ,
      "grade_title"  varchar(50) NOT NULL,
		"prefix" 		varchar(15),
       PRIMARY KEY ("grade_ix"),
		 unique("grade_title"));

grant all on "min"."df_grade" to min_user;

//Customer Info

CREATE TABLE "min"."df_cust"
         ( "min_uid" varchar(50) NOT NULL DEFAULT current user,
			"min_mid" varchar(50)  ,
			"min_stat" varchar(50)  ,
			"cust_ix" numeric(18,0) NOT NULL ,			
			"cust_cd" varchar(15) NOT NULL ,			
         "cust_title" varchar(50) NOT NULL ,			
			"address" varchar(250)  ,			
			"destination" varchar(200),
         PRIMARY KEY ("cust_ix"),
       		  ); 

grant all on "min"."df_cust" to min_user;


//Daily Plucking leaf

CREATE TABLE "min"."tr_leaf_pluck"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"pluck_ix" numeric(18,0),
		"acyear_ix" 	numeric(18,0) not null,
		"docno"			varchar(30),
		"docdt" date NOT NULL ,
		"weight" numeric(12,2),
      "notes" varchar(500),
       PRIMARY KEY ("pluck_ix")
		 ,FOREIGN KEY "acyear_ix" ("acyear_ix")
       REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT);
grant all on "min"."tr_leaf_pluck" to min_user;

//daily sale leaf

CREATE TABLE "min"."tr_leaf_sale"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"sale_ix" numeric(18,0),
		"docno"			varchar(30),
		"docdt" date NOT NULL ,
		"acyear_ix" 	numeric(18,0) not null,
		"weight" numeric(12,2),
      "notes" varchar(500),
       PRIMARY KEY ("sale_ix")
		, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
		 );
grant all on "min"."tr_leaf_sale" to min_user;

//Daily closing balance of leaf

CREATE TABLE "min"."tr_leaf_balance"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"balance_ix" numeric(18,0),
		"docno"			varchar(30),
		"docdt" date NOT NULL ,
		"acyear_ix" 	numeric(18,0) not null,
		"weight" numeric(12,2),
      "notes" varchar(500),
       PRIMARY KEY ("balance_ix")
		, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
		 );
grant all on "min"."tr_leaf_balance" to min_user;

//Drier mouth weighment

CREATE TABLE "min"."tr_prod_drier"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"drier_ix" 		numeric(18,0),
		"docdt" 		date NOT NULL ,
		"acyear_ix" 	numeric(18,0) not null,
		"fr_cntr"  		numeric(18,0),
		"to_cntr"  		numeric(18,0),
		"wt_per_cntr"	numeric(7,2),	
		"extra_wt" 		numeric(10,2),
		"net_wt" 		numeric(12,2),
      "notes" 			varchar(500),
       PRIMARY KEY ("drier_ix")
		, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
		 );
grant all on "min"."tr_prod_drier" to min_user;

//Daily Packing information

CREATE TABLE "min"."tr_tea_packed"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"pack_ix" 		numeric(18,0),
		"grade_ix"		numeric(18,0) NOT NULL,
		"docdt" 			date NOT NULL,
		"acyear_ix" 	numeric(18,0) not null,
		"co_ix" 			numeric(18,0) not null,
		"godown_ix" 	numeric(18,0),
		"inv_no"			numeric(10,0),
		"fr_slno"  		numeric(10,0),
		"to_slno"  		numeric(10,0),
		"fr_prod_dt"	date,
		"to_prod_dt"	date,
		"lot_no"			varchar(50),
		"pack_type"		varchar(50),
		"no_of_bags"	numeric(10,2),	
		"wt_per_bags"	numeric(10,2),
		"gross_wt"		numeric(12,2),	
		"tare_wt" 		numeric(10,2),
		"net_wt" 		numeric(12,2),
      "notes" 			varchar(200),
       PRIMARY KEY ("pack_ix")
		, FOREIGN KEY "grade_ix" ("grade_ix")
       	 REFERENCES "min"."df_grade"
       	ON DELETE  RESTRICT
		, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
		, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
		, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
		 );
grant all on "min"."tr_tea_packed" to min_user;

//Invoice slip

CREATE TABLE "min"."tr_garden_inv"
                      (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"inv_ix" 	numeric(18,0) NOT NULL ,
			"co_ix" 		numeric(18,0) not null,
			"godown_ix" numeric(18,0),
			"cust_ix" numeric(18,0),
			"acyear_ix" numeric(18,0) not null,			
         "inv_no" 	varchar(30) NOT NULL ,
         "inv_dt" 	date NOT NULL ,
			"ce_inv_no" varchar(30)  ,
         "ce_inv_dt" date  ,			
			"desp_dt"	date,
			"lr_no"		varchar(30),
			"lr_dt"		date,			
			"wagon_no"	varchar(30),
			"transport"	varchar(100) ,
			"net_wt"		numeric(12,2),
			"narration" varchar(250)
         , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT	
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_garden_inv" to min_user;
 
CREATE TABLE "min"."tr_garden_inv_detl"
                      (
			"inv_detl_ix" 		numeric(18,0) NOT NULL ,
			"inv_ix" 		numeric(18,0) NOT NULL ,
         "slno" 			numeric(5,0)  ,
			"grade_ix"		numeric(18,0) NOT NULL,
         "pack_ix" 		numeric(18,0) NOT NULL,
			"pack_type"		varchar(50),			
			"fr_slno"  		numeric(10,0),
			"to_slno"  		numeric(10,0),
			"no_of_bags"	numeric(10,2),	
			"wt_per_bags"	numeric(10,2),
			"gross_wt"		numeric(12,2),	
			"tare_wt" 		numeric(10,2),
			"net_wt" 		numeric(12,2)
         , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "grade_ix" ("grade_ix"
       ) REFERENCES "min"."df_grade"
       ON DELETE  RESTRICT
		, FOREIGN KEY "pack_ix" ("pack_ix"
       ) REFERENCES "min"."tr_tea_packed"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_garden_inv"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_garden_inv_detl" to min_user;

//Excise despatch Invoice 

CREATE TABLE "min"."tr_excise_inv"
          (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"exc_inv_ix"		numeric(18,0) NOT NULL ,
			"co_ix" 				numeric(18,0) not null,
			"godown_ix" 		numeric(18,0),
			"cust_ix" 			numeric(18,0),
			"acyear_ix" 		numeric(18,0) not null,			
         "ref_no" 			varchar(30)  ,
         "desp_dt" 			date NOT NULL ,
			"prep_time" 		time,
			"removal_time" 	varchar(50),
			"adj_type"			varchar(10),
			"adj_ix" 			numeric(18,0),
			"pb_ix"	  			numeric(18,0),
			"fa_ix"   			numeric(18,0),
			"adj_ac_ix"			numeric(18,0),
			"net_wt"				numeric(12,2),
			"excise_amt"		numeric(12,2),
			"cess_amt"			numeric(12,2),
			"pla_no"				varchar(50),
			"notification_no" varchar(50),	
			"lr_no"				varchar(30),
			"lr_dt"				date,			
			"wagon_no"			varchar(30),
			"transport"			varchar(100) ,
			"narration" 		varchar(250)
         , PRIMARY KEY ("exc_inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT	
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "pb_ix" ("pb_ix")
       	 REFERENCES "min"."df_pb"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "adj_ac_ix" ("adj_ac_ix")
       	 REFERENCES "min"."df_ac"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "fa_ix" ("fa_ix")
       	 REFERENCES "min"."tr_fa"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_excise_inv" to min_user;
 
CREATE TABLE "min"."tr_excise_inv_detl"
                      (
			"exc_inv_detl_ix" 	numeric(18,0) NOT NULL ,
			"exc_inv_ix" 		numeric(18,0) NOT NULL ,
			"inv_detl_ix" 	numeric(18,0) NOT NULL ,
         "slno" 			numeric(5,0)  ,
			"grade_ix"		numeric(18,0) NOT NULL,
			"pack_type"		varchar(50),         		
			"fr_slno"  		numeric(10,0),
			"to_slno"  		numeric(10,0),
			"no_of_bags"	numeric(10,2),	
			"wt_per_bags"	numeric(10,2),
			"gross_wt"		numeric(12,2),	
			"tare_wt" 		numeric(10,2),
			"net_wt" 		numeric(12,2)
         , PRIMARY KEY ("exc_inv_detl_ix")
       , FOREIGN KEY "grade_ix" ("grade_ix"
       ) REFERENCES "min"."df_grade"
       ON DELETE  RESTRICT
		, FOREIGN KEY "inv_detl_ix" ("inv_detl_ix"
       ) REFERENCES "min"."tr_garden_inv_detl"
       ON DELETE  RESTRICT
       , FOREIGN KEY "exc_inv_ix" ("exc_inv_ix"
       ) REFERENCES "min"."tr_excise_inv"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_excise_inv_detl" to min_user;

alter table min.tr_tea_packed add "pack_type" varchar(50);
alter table min.tr_garden_inv_detl add "pack_type" varchar(50);
alter table min.tr_excise_inv_detl add "pack_type" varchar(50);






