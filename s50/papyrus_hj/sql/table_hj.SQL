//company info

CREATE TABLE "min"."df_co"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		 "co_ix" numeric(18,0) NOT NULL ,
		 "co_cd" varchar(15)  ,
		 "co_title" varchar(50) NOT NULL ,
		 "address" varchar(200)  ,
		 "notes" varchar(500),
		 "itax" varchar(50),
		 "stax" varchar(50),
		 unique	(co_cd,co_title),
       		 PRIMARY KEY ("co_ix"));
grant all on "min"."df_co" to min_user;

//constant info
CREATE TABLE "minsys"."min_const"
                      ("const_ix" numeric(18,0) NOT NULL ,
                     "const_user" varchar(50) NOT NULL ,
                     "const_name" varchar(50) NOT NULL ,
                     "const_value" varchar(500)  ,
                     "const_default" varchar(50)  ,
                     "const_remarks" varchar(100)  ,
                     "co_ix" numeric(18,0)
              , PRIMARY KEY ("const_ix")
       , FOREIGN KEY "df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       );
grant all on "minsys"."min_const" to min_user;

//Godown Information

CREATE TABLE "min"."df_godown"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	 "godown_ix" numeric(18,0) NOT NULL ,
             	 "godown_cd" varchar(15)  ,
             	 "godown_title" varchar(50) NOT NULL ,
             	 "address" varchar(200)  ,
             	 "notes" varchar(100),
		 unique	(godown_cd),
       		 PRIMARY KEY ("godown_ix"));

grant all on "min"."df_godown" to min_user;

//Transporter info

CREATE TABLE "min"."df_transport"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	 "transport_ix" numeric(18,0) NOT NULL ,
             	 "transport_cd" varchar(15)  ,
             	 "transport_title" varchar(50) NOT NULL ,
             	 "address" varchar(200)  ,
             	 "notes" varchar(100),
		 unique	(transport_cd),
       		 PRIMARY KEY ("transport_ix"));
grant all on "min"."df_transport" to min_user;

//Contractor Info

CREATE TABLE "min"."df_contractor"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	 "contractor_ix" numeric(18,0) NOT NULL ,
             	 "contractor_cd" varchar(15)  ,
             	 "contractor_title" varchar(50) NOT NULL ,
             	 "address" varchar(200)  ,
             	 "notes" varchar(100),
		 unique	(contractor_cd),
       		 PRIMARY KEY ("contractor_ix"));
grant all on "min"."df_contractor" to min_user;

//M/c info

CREATE TABLE "min"."df_machine"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	 "machine_ix" numeric(18,0) NOT NULL ,
             	 "machine_cd" varchar(15)  ,
             	 "machine_title" varchar(50) NOT NULL ,             	 
             	 "notes" varchar(200),
		 unique	(machine_cd),
       		 PRIMARY KEY ("machine_ix"));
grant all on "min"."df_machine" to min_user;



//Quality Grouping

CREATE TABLE "min"."df_qlty_group"
               (
		"qlty_group_ix" numeric(18,0) NOT NULL ,
              	"qlty_group_title" varchar(50) NOT NULL,
		"mc_catg" varchar(15),
       		 PRIMARY KEY ("qlty_group_ix"),
		 unique("qlty_group_title"));
grant all on "min"."df_qlty_group" to min_user;

//Quality description

CREATE TABLE "min"."df_qlty_desc"
               ("qlty_desc" varchar(50) NOT NULL,
       		 PRIMARY KEY ("qlty_desc"));
grant all on "min"."df_qlty_desc" to min_user;

//Quality info

CREATE TABLE "min"."df_qlty"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"qlty_ix" numeric(18,0) NOT NULL ,
      "qlty_cd" varchar(15) NOT NULL ,
      "qlty_title" varchar(50) NOT NULL ,
      "qlty_gsm" numeric(4,0) NOT NULL ,
      "qlty_size1" numeric(6,2) ,
		"qlty_size2" numeric(6,2) ,
       "qlty_ream_wt" numeric(8,3)  ,
		"qlty_net_wt"  numeric(8,3)  ,
		"pkg_matl_wt"  numeric(8,3)  ,
		"rls_sheet"    varchar(15) ,
		"no_of_sheet"  numeric(18,0),
		"qlty_mill_code" varchar(15) NOT NULL ,
		"qlty_group_ix" numeric(18,0) NOT NULL ,
		"qlty_excise_tarriff_heading" varchar(50) NOT NULL ,
		"qlty_rate_pmt" numeric(10,2) NOT NULL ,
		"qlty_special_discount_pmt" numeric(10,2) NOT NULL ,
		"qlty_excise_rate" numeric(10,2) NOT NULL ,
		"qlty_excise_cess_rate" numeric(10,3) NOT NULL ,
		FOREIGN KEY "qlty_group_ix" ("qlty_group_ix") 
		 REFERENCES "min"."df_qlty_group"
       		 ON DELETE  RESTRICT,
        PRIMARY KEY ("qlty_ix"));
grant all on "min"."df_qlty" to min_user;
 
CREATE UNIQUE INDEX "qlty_cd"
        ON "min"."df_qlty"
        ("qlty_cd" );


CREATE TABLE "min"."df_st"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"st_ix" numeric(18,0) NOT NULL ,
		"prn_no" numeric(1,0) not null,
		"st_title" varchar(50) NOT NULL ,
		"st_rate" numeric(10,2)  ,
		"st_sc_rate" numeric(10,2)  ,
		"st_catg" varchar(15),
      "st_decl_form_no" varchar(50)  ,
		unique("st_title"),
       		 PRIMARY KEY ("st_ix"));

grant all on "min"."df_st" to min_user;

//Ledger type info

CREATE TABLE "min"."df_ldg_type"
               (
		"ldg_type_no" numeric(18,0) NOT NULL ,
       		"prefix" varchar(50) NOT NULL,		
  		PRIMARY KEY ("ldg_type_no"),
		 );
grant all on "min"."df_ldg_type" to min_user;

//Customer group info

CREATE TABLE "min"."df_cust_group"
               (
		"cust_group_ix" numeric(18,0) NOT NULL ,
		"cust_group_title" varchar(150) NOT NULL ,
		"cust_alloc" numeric(7,2),
		unique("cust_group_title"),
		 PRIMARY KEY ("cust_group_ix"));

grant all on "min"."df_cust_group" to min_user;

//Customer Info

CREATE TABLE "min"."df_cust"
                      ( "min_uid" varchar(50) NOT NULL DEFAULT current user,
			"min_mid" varchar(50)  ,
			"min_stat" varchar(50)  ,
			"cust_ix" numeric(18,0) NOT NULL ,
			"ref_cust_ix" numeric(18,0)  ,
			"cust_cd" varchar(15) NOT NULL ,
			"mill_gl_cd" varchar(15)  ,
			"mill_sl_cd" varchar(15)  ,
          		"cust_title" varchar(50) NOT NULL ,
			"cust_type" varchar(10),
			"ldg_type_no" numeric(18,0),
			"address" varchar(250)  ,                     	
			"cust_group_ix" numeric(18,0) ,
			"inc_rate" numeric(12,2) ,
			"st_ix" numeric(18,0),
 			"cst_no"	varchar(100),
			"st_no"	varchar(100),
			"ecc_no" varchar(50),
			"range"  varchar(50),
			"division" varchar(50),
			"coll_rate" varchar(50),
			"excise_reg" varchar(50),
			"destination" varchar(200),
              		 PRIMARY KEY ("cust_ix"),
       		 FOREIGN KEY "cust_group_ix" ("cust_group_ix") 
		 REFERENCES "min"."df_cust_group"
       		 ON DELETE  RESTRICT,
		 FOREIGN KEY "st_ix" ("st_ix") 
		 REFERENCES "min"."df_st"
       		 ON DELETE  RESTRICT,
		 FOREIGN KEY "ldg_type_no" ("ldg_type_no") 
		 REFERENCES "min"."df_ldg_type"
       		 ON DELETE  RESTRICT,
		 FOREIGN KEY "ref_cust_ix" ("ref_cust_ix") 
		 REFERENCES "min"."df_cust"
       		 ON DELETE  RESTRICT );
 
CREATE UNIQUE INDEX "cust_cd"
        ON "min"."df_cust"
        ("cust_cd" );
grant all on "min"."df_cust" to min_user;



//Holiday Info
/*
CREATE TABLE "min"."df_holi"
               (
		"holi_ix" numeric(18,0),
		"holi_dt" date NOT NULL ,
       "holi_detl" varchar(50),
       PRIMARY KEY ("holi_ix"),
		 unique("holi_dt"));
grant all on "min"."df_holi" to min_user;

*/
//Receipting Reels (Inword challan)

CREATE TABLE  "min"."tr_inchal_st"
               (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(50)  ,
		"min_stat" 	varchar(50)  ,
		"inchal_ix" 	numeric(18,0) NOT NULL ,
		"co_ix"		numeric(18,0) not null,
		"godown_ix" 	numeric(18,0),
		"acyear_ix" 	numeric(18,0) not null,
		"ref_no"    	varchar(15),
		"qlty_from" 	varchar(15),		
		"load_key_no" 	varchar(15),
		"wagon_no" 	varchar(15),
		"inchal_memono" varchar(15) NOT NULL ,
		"inchal_memodt" date NOT NULL ,
		"inchal_rrno" 	varchar(15)  ,
		"inchal_rrdt" 	date  ,
		"inchal_trname" varchar(50)  ,
		"inchal_rcptdt" date  ,
		"inchal_tot_wt" numeric(13,3),
		"net_amt" numeric(12,2),
		"narration" 	varchar(250),
        PRIMARY KEY ("inchal_ix")
	, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_inchal_st" to min_user;

CREATE UNIQUE INDEX "load_key_no"
        ON "min"."tr_inchal_st"
        ("inchal_memono","acyear_ix" );

CREATE TABLE "min"."tr_inchal_item_st"
                      ( "inchal_detl_ix" numeric(18,0) NOT NULL ,
			"inchal_ix" 	numeric(18,0) NOT NULL ,
			"inchal_slno" 	numeric(5,0) NOT NULL ,
			"qlty_ix" 	numeric(18,0) NOT NULL ,			
			"fr_rls_slno" 	numeric(8,0),
			"to_rls_slno" 	numeric(8,0),
			"lotno" 	varchar(15)  ,
			"no_of_reels" 	numeric(10,2)  ,
			"no_of_reams" 	numeric(10,2)  ,
			"qlty_qnty" 	numeric(12,2)
              	, PRIMARY KEY ("inchal_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inchal_ix" ("inchal_ix"
       ) REFERENCES "min"."tr_inchal_st"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inchal_item_st" to min_user; 

//Reels detail (receipt inword chalan detl)

CREATE TABLE "min"."tr_inchal_reel_detl"
          ( "inchal_detl_ix" numeric(18,0) NOT NULL ,
			"reel_ix" 	numeric(18,0) NOT NULL ,
          "slno" 		numeric(5,0)  ,                     				
			"rls_slno" 	numeric(8,0),                     	
			"gross_wt" 	numeric(10,2)  ,
			"pkg_matl_wt" 	numeric(10,2)  ,
			"tare_wt" 		numeric(10,2),
			"ret_flg"	varchar(10)
              	, PRIMARY KEY ("reel_ix")       
       , FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix"
       ) REFERENCES "min"."tr_inchal_item_st"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inchal_reel_detl" to min_user; 

//Cutting Advice 

CREATE TABLE "min"."tr_cutadv"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(15)  ,
		"min_stat" varchar(15)  ,
		"cutadv_ix" numeric(18,0) NOT NULL ,
		"co_ix" numeric(18,0) NOT NULL,
		"godown_ix" numeric(18,0),
		"acyear_ix" numeric(18,0),
		 "cutadv_no" varchar(15) NOT NULL ,
		 "cutadv_dt" date NOT NULL ,
		 "machine_ix" numeric(18,0) NOT NULL ,
		 "tot_wt" numeric(13,3) NOT NULL ,
		"narration" varchar(250),		
               PRIMARY KEY ("cutadv_ix")
       , FOREIGN KEY "machine_ix" ("machine_ix")
        REFERENCES "min"."df_machine"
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

grant all on "min"."tr_cutadv" to min_user;
 


CREATE TABLE "min"."tr_cutadv_detl"
                      (
			"cutadv_detl_ix" numeric(18,0), 
			"cutadv_ix" numeric(18,0) NOT NULL ,
			"slno" numeric(5,0) NOT NULL ,
			"qlty_ix" numeric(18,0) NOT NULL ,
			"reel_ix" numeric(18,0), 
			"qnty" numeric(12,2)
              , PRIMARY KEY ("cutadv_detl_ix" )
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
	, FOREIGN KEY "reel_ix" ("reel_ix"
       ) REFERENCES "min"."tr_inchal_reel_detl"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cutadv_ix" ("cutadv_ix"
       ) REFERENCES "min"."tr_cutadv"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_cutadv_detl" to min_user; 


//indent - Confirmation order

CREATE TABLE  "min"."tr_indent"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"indent_ix" numeric(18,0) NOT NULL ,
		"co_ix"	numeric(18,0) not null,		
		"acyear_ix" numeric(18,0) not null,
		"indent_no"    varchar(15),
		"indent_dt"	date,
		"co_no"	    varchar(15),
		"co_dt"	    date,
		"cust_ix"  numeric(18,0) ,
		"dely_prd" varchar(100),	              	
		"particulars" varchar(250),
		"consignee"  varchar(100),
		"mode_of_trns" varchar(100),
		"lr_details"  varchar(100),
        PRIMARY KEY ("indent_ix")
	, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "cust_ix" ("cust_ix")
       	 REFERENCES "min"."df_cust"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_indent" to min_user;

CREATE UNIQUE INDEX "indent_no"
        ON "min"."tr_indent"
        ("indent_no","acyear_ix" );

CREATE TABLE "min"."tr_indent_detl"
                      ( "indent_detl_ix" numeric(18,0) NOT NULL ,
			"indent_ix" numeric(18,0) NOT NULL ,
                     	"slno" numeric(5,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
	               	"qnty" numeric(12,2),
			"completed"   varchar(10),
			"particulars" varchar(250) 
              	, PRIMARY KEY ("indent_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "indent_ix" ("indent_ix"
       ) REFERENCES "min"."tr_indent"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_indent_detl" to min_user; 


//Invoicing
 
CREATE TABLE "min"."tr_inv"
                      (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"inv_ix" 	numeric(18,0) NOT NULL ,
			"co_ix" 	numeric(18,0) not null,
			"godown_ix" 	numeric(18,0),
			"acyear_ix" 	numeric(18,0) not null,
			"transport_ix" 	numeric(18,0),
                     	"inv_no" 	varchar(30) NOT NULL ,
                     	"inv_dt" 	date NOT NULL ,
			"tax_slno"	varchar(50),
			"tax_dt"	date,
			"lr_no"		varchar(30),
			"lr_dt"		date,			
			"wagon_no"	varchar(30),
			"destination"	varchar(100) ,                    	
			"freight_amt"	numeric(12,0),
                     	"cust_ix" 	numeric(18,0) NOT NULL ,
			"ldg_type_no"	numeric(10,0)  ,			
                     	"due_dt" 	date  ,
			"gross_amt"	numeric(10,2)  ,			
                     	"inc_rate" 	numeric(10,2)  ,
                     	"inc_amt" 	numeric(10,2)  ,
			"ins_rate" 	numeric(10,2)  ,
                     	"ins_amt" 	numeric(10,2)  ,
                     	"cd_rate" 	numeric(10,2)  ,
                     	"cd_amt" 	numeric(10,2)  ,
                     	"st_ix" 	numeric(18,0)  ,
                     	"st_rate" 	numeric(10,2)  ,
                     	"st_amt" 	numeric(10,2)  ,
                     	"st_sc_rate" 	numeric(10,2)  ,
                     	"st_sc_amt" 	numeric(10,2)  ,
                     	"ro_amt" 	numeric(10,2)  ,
			"net_amt" 	numeric(10,2)  ,                     	
			"narration" 	varchar(250)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "st_ix" ("st_ix"
       ) REFERENCES "min"."df_st"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "transport_ix" ("transport_ix")
       	 REFERENCES "min"."df_transport"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_inv" to min_user;
 
CREATE TABLE "min"."tr_inv_detl"
                      (
			"inv_detl_ix" 		numeric(18,0) NOT NULL ,
			"inv_ix" 		numeric(18,0) NOT NULL ,
                     	"slno" 			numeric(5,0)  ,
                     	"qlty_ix" 		numeric(18,0) NOT NULL ,
                     	"indent_detl_ix" 	numeric(18,0), 
                     	"no_of_bales" 		numeric(10,2)  ,
                     	"no_of_reams" 		numeric(10,2)  ,
			"fr_bdl_slno" 		numeric(18,0)  ,
			"to_bdl_slno" 		numeric(18,0)  ,
			"lot_no"		varchar(30),
                     	"qnty" 			numeric(10,2)  ,
                     	"rate" 			numeric(10,2) NOT NULL ,
                     	"amt" 			numeric(12,2) NOT NULL ,
                     	"special_discount_rate" numeric(10,2)  ,
                     	"special_discount_amt" 	numeric(10,2)  ,
                     	"assessable_value" 	numeric(10,2)  ,
                     	"excise_amt" 		numeric(10,2)  ,
                     	"cess_amt" 		numeric(10,2)  ,
			"mill_chal_no"		varchar(30),
			"mill_dt"		date,
			"mill_qnty"		numeric(10,2)
              , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
	, FOREIGN KEY "indent_detl_ix" ("indent_detl_ix"
       ) REFERENCES "min"."tr_indent_detl"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_inv"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inv_detl" to min_user;



//Daily Cutting (Conversion To Sheet) 

CREATE TABLE "min"."tr_daily_cut"
                (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(15)  ,
		"min_stat" 	varchar(15)  ,
		"cut_ix" 	numeric(18,0) NOT NULL ,
		"co_ix" 	numeric(18,0) NOT NULL,
		"godown_ix" 	numeric(18,0),
		"acyear_ix" 	numeric(18,0),
		"ref_no" 	varchar(15)  ,
		"cut_dt" 	date NOT NULL ,
		"machine_ix" 	numeric(18,0) NOT NULL ,
		"shift"   	varchar(10),
		"work_hr" 	time,
		"stop_hr" 	time,
		"stop_reason" 	varchar(250),
		"contractor_ix" numeric(18,0),	
		"tot_wt" 	numeric(13,3) NOT NULL ,				
               PRIMARY KEY ("cut_ix")
       , FOREIGN KEY "machine_ix" ("machine_ix")
        REFERENCES "min"."df_machine"
       ON DELETE  RESTRICT
	, FOREIGN KEY "contractor_ix" ("contractor_ix")
        REFERENCES "min"."df_contractor"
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

grant all on "min"."tr_daily_cut" to min_user;
 


CREATE TABLE "min"."tr_daily_cut_detl"
                      (
			"cut_detl_ix" 	numeric(18,0), 
			"cut_ix" 	numeric(18,0) NOT NULL ,
			"slno" 		numeric(5,0) NOT NULL ,
			"qlty_ix" 	numeric(18,0) NOT NULL ,
			"no_of_reams"   numeric(12,2) NOT NULL	,		
			"qnty" 		numeric(12,2) 
              , PRIMARY KEY ("cut_detl_ix" )
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "cut_ix" ("cut_ix"
       ) REFERENCES "min"."tr_daily_cut"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_daily_cut_detl" to min_user; 


//Daily Bundling (Conversion To Sheet) 

CREATE TABLE "min"."tr_daily_bdl"
                (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(15)  ,
		"min_stat" 	varchar(15)  ,
		"bdl_ix" 	numeric(18,0) NOT NULL ,
		"co_ix" 	numeric(18,0) NOT NULL,
		"godown_ix" 	numeric(18,0),
		"acyear_ix" 	numeric(18,0),
		"ref_no" 	varchar(15)  ,
		"bdl_dt" 	date NOT NULL ,
		"machine_ix" 	numeric(18,0) NOT NULL ,
		"shift"   	varchar(10),
		"work_hr" 	time,
		"stop_hr" 	time,
		"stop_reason" 	varchar(250),
		"contractor_ix" numeric(18,0),	
		"tot_wt" 	numeric(13,3) NOT NULL ,				
               PRIMARY KEY ("bdl_ix")
       , FOREIGN KEY "machine_ix" ("machine_ix")
        REFERENCES "min"."df_machine"
       ON DELETE  RESTRICT
	, FOREIGN KEY "contractor_ix" ("contractor_ix")
        REFERENCES "min"."df_contractor"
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

grant all on "min"."tr_daily_bdl" to min_user;
 


CREATE TABLE "min"."tr_daily_bdl_detl"
                      (
			"bdl_detl_ix" 	numeric(18,0), 
			"bdl_ix" 	numeric(18,0) NOT NULL ,
			"slno" 		numeric(5,0)  NOT NULL ,
			"qlty_ix" 	numeric(18,0) NOT NULL ,
			"no_of_bales"   numeric(12,2) NOT NULL	,
			"no_of_reams"   numeric(12,2) NOT NULL	,		
			"qnty" 		numeric(12,2),
			"fr_bdl_slno"   numeric(18,0),
			"to_bdl_slno"   numeric(18,0)
              , PRIMARY KEY ("bdl_detl_ix" )
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "bdl_ix" ("bdl_ix"
       ) REFERENCES "min"."tr_daily_bdl"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_daily_bdl_detl" to min_user; 

//Transfer reel for sale

CREATE TABLE "min"."tr_trns_sale"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(15) NULL,
	"min_stat"      		varchar(15) NULL,
	"trns_ix"       		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	"doc_no"        		varchar(15) NULL,
	"doc_dt"        		date NULL,
	"tot_wt"        		numeric(13,3) NOT NULL,
	"narration"     		varchar(250) NULL,
	PRIMARY KEY ("trns_ix") ,
	 FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix"),
	 FOREIGN KEY "godown_ix" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix"),
	 FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")
	
);

grant all on "min"."tr_trns_sale" to min_user
;
CREATE TABLE "min"."tr_trns_sale_detl"
(
	"trns_detl_ix"  		numeric(18,0) NOT NULL,
	"trns_ix"       		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"reel_ix"       		numeric(18,0) NULL,
	"qnty"  			numeric(12,2) NULL,
	PRIMARY KEY ("trns_detl_ix") ,
	FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix"),
 	FOREIGN KEY "reel_ix" ("reel_ix") 
	REFERENCES "min"."tr_inchal_reel_detl" ("reel_ix"),
 	FOREIGN KEY "trns_ix" ("trns_ix") 
	REFERENCES "min"."tr_trns_sale" ("trns_ix")
);

grant all on "min"."tr_trns_sale_detl" to min_user
;

//Sale return 

CREATE TABLE "min"."tr_inv_ret"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(15) NULL,
	"min_stat"      		varchar(15) NULL,
	"inv_ret_ix"    		numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"godown_ix"     		numeric(18,0) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"doc_no"        		varchar(30) NULL,
	"doc_dt"        		date NOT NULL,
	"cust_ix"       		numeric(18,0) NOT NULL,
	"inv_ix"        		numeric(18,0) NULL,
	"narration"     		varchar(250) NULL,
	PRIMARY KEY ("inv_ret_ix"),
 	FOREIGN KEY "cust_ix" ("cust_ix") 
	REFERENCES "min"."df_cust" ("cust_ix"),
 	FOREIGN KEY "inv_ix" ("inv_ix") 
	REFERENCES "min"."tr_inv" ("inv_ix"),
 	FOREIGN KEY "co_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix"),
 	FOREIGN KEY "godown_ix" ("godown_ix") 
	REFERENCES "min"."df_godown" ("godown_ix"),
 	FOREIGN KEY "acyear_ix" ("acyear_ix") 
	REFERENCES "min"."df_acyear" ("acyear_ix")

);

grant all on "min"."tr_inv_ret" to min_user
;


CREATE TABLE "min"."tr_inv_ret_detl"
(
	"inv_ret_detl_ix"       	numeric(18,0) NOT NULL,
	"inv_ret_ix"    		numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"no_of_bales"   		numeric(10,2) NULL,
	"no_of_reams"   		numeric(10,2) NULL,
	"fr_bdl_slno"   		numeric(18,0) NULL,
	"to_bdl_slno"   		numeric(18,0) NULL,
	"lot_no"        		varchar(30) NULL,
	"qnty"  			numeric(10,2) NULL,
	PRIMARY KEY ("inv_ret_detl_ix"),
 	FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix"),
 	FOREIGN KEY "inv_ret_ix" ("inv_ret_ix") 
	REFERENCES "min"."tr_inv_ret" ("inv_ret_ix")

);

grant all on "min"."tr_inv_ret_detl" to min_user
;

//Return reel from cutting advice


CREATE TABLE "min"."tr_cutadv_ret"
(
	"cutadv_ret_ix" 		numeric(18,0) NOT NULL,
	"cutadv_detl_ix"        	numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"rls_slno"      		numeric(18,0) NOT NULL,
	"qlty_ix"       		numeric(18,0) NOT NULL,
	"reel_ix"       		numeric(18,0) NOT NULL,
	"qnty"  			numeric(12,2) NULL,
	PRIMARY KEY ("cutadv_ret_ix") ,
 	FOREIGN KEY "qlty_ix" ("qlty_ix") 
	REFERENCES "min"."df_qlty" ("qlty_ix"),
 	FOREIGN KEY "reel_ix" ("reel_ix") 
	REFERENCES "min"."tr_inchal_reel_detl" ("reel_ix"),
 	FOREIGN KEY "cutadv_detl_ix" ("cutadv_detl_ix") 
	REFERENCES "min"."tr_cutadv_detl" ("cutadv_detl_ix")
)
;

grant all on "min"."tr_cutadv_ret" to min_user;


