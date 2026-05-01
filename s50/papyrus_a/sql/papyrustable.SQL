//Account Head

CREATE TABLE "min"."df_ac"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
              	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
              	"ac_ix" numeric(18,0) NOT NULL ,
              	"ac_cd" varchar(15)  ,
              	"ac_title" varchar(50) NOT NULL ,
             	"address" varchar(200)  ,
              	"notes" varchar(500)  ,
		"cost_cent_cd" varchar(15),
		"print_ord" varchar(15),
             	"ac_type" char(10),
       		 PRIMARY KEY ("ac_ix"));
 
CREATE UNIQUE INDEX "ac_cd"
        ON "min"."df_ac"
        ("ac_cd" );

grant all on "min"."df_ac" to min_user;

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
		 unique	(co_cd,co_title),
       		 PRIMARY KEY ("co_ix"));
grant all on "min"."df_co" to min_user;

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
			"ac_ix" numeric(18,0) NOT NULL ,
                    	"cust_cd" varchar(15) NOT NULL ,
                     	"cust_mill_cd" varchar(15) NOT NULL ,
                     	"cust_title" varchar(50) NOT NULL ,
                    	"cust_add1" varchar(250)  ,                     	
                     	"cust_group_ix" numeric(18,0) ,
 			"cst_no"	varchar(100),
			"st_no"	varchar(100),
              		 PRIMARY KEY ("cust_ix"),
       		 FOREIGN KEY "cust_group_ix" ("cust_group_ix") 
		 REFERENCES "min"."df_cust_group"
       		 ON DELETE  RESTRICT,
		 FOREIGN KEY "ac_ix" ("ac_ix") 
		 REFERENCES "min"."df_ac"
       		 ON DELETE  RESTRICT );
 
CREATE UNIQUE INDEX "cust_cd"
        ON "min"."df_cust"
        ("cust_cd" );
grant all on "min"."df_cust" to min_user;

//Dep.a/c Title i.e Bank title for printing of payslip

CREATE TABLE "min"."df_depac"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"depac_ix" numeric(18,0) NOT NULL ,
              	"depac_title" varchar(150) NOT NULL ,
              	"ac_ix" numeric(18,0)  ,
        PRIMARY KEY ("depac_ix"));
grant all on "min"."df_depac" to min_user;

//Holiday Info

CREATE TABLE "min"."df_holi"
               (
		"holi_ix" numeric(18,0),
		"holi_dt" date NOT NULL ,
              	"holi_detl" varchar(50),
       		 PRIMARY KEY ("holi_ix"),
		 unique("holi_dt"));
grant all on "min"."df_holi" to min_user;

//Prime book info

CREATE TABLE "min"."df_pb"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
                "min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
              	"pb_ix" numeric(18,0) NOT NULL ,
              	"pb_cd" varchar(15)  ,
              	"pb_title" varchar(50) NOT NULL ,
             	"pb_type" varchar(10) NOT NULL ,
              	"ac_ix" numeric(18,0) NOT NULL ,
              	"notes" varchar(500),
		"xf_flg" varchar(10),
		unique(pb_cd)	
       , PRIMARY KEY ("pb_ix"));
grant all on "min"."df_pb" to min_user; 

//Fa Posting Info

CREATE TABLE "min"."df_fa_post"
                      ("fapost_ix" numeric(18,0) NOT NULL ,
                     "module_id" varchar(50) NOT NULL ,
                     "post_id" varchar(50) NOT NULL ,
                     "pb_ix" numeric(18,0)  ,
                     "ac_ix" numeric(18,0)  ,
                     "print_summary" varchar(50)
              , PRIMARY KEY ("fapost_ix")
       , FOREIGN KEY "df_ac" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "df_pb" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_fa_post unique (module_id,post_id)"
        ON "min"."df_fa_post"
        ("module_id" ,
       "post_id" );

grant select on "min"."df_fa_post" to min_user 

//Quality Grouping

CREATE TABLE "min"."df_qlty_group"
               (
		"qlty_group_ix" numeric(18,0) NOT NULL ,
              	"qlty_group_title" varchar(50) NOT NULL,
		"mc_catg" varchar(15),
       		 PRIMARY KEY ("qlty_group_ix"),
		 unique("qlty_group_title"));
grant all on "min"."df_qlty_group" to min_user;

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
              	"qlty_mill_code" varchar(15) NOT NULL ,
              	"qlty_group_ix" numeric(18,0) NOT NULL ,
              	"qlty_excise_tarriff_heading" varchar(50) NOT NULL ,
              	"qlty_rate_pmt" numeric(10,2) NOT NULL ,
              	"qlty_special_discount_pmt" numeric(10,2) NOT NULL ,
              	"qlty_excise_rate" numeric(10,2) NOT NULL ,
              	"qlty_excise_cess_rate" numeric(10,3) NOT NULL ,
					 freight_rbt_rate numeric(10,2) NOT NULL,
		FOREIGN KEY "qlty_group_ix" ("qlty_group_ix") 
		 REFERENCES "min"."df_qlty_group"
       		 ON DELETE  RESTRICT,
        PRIMARY KEY ("qlty_ix"));
grant all on "min"."df_qlty" to min_user;
 
CREATE UNIQUE INDEX "qlty_cd"
        ON "min"."df_qlty"
        ("qlty_cd" );

//Quality description

CREATE TABLE "min"."df_qlty_desc"
               ("qlty_desc" varchar(50) NOT NULL,
       		 PRIMARY KEY ("qlty_desc"));
grant all on "min"."df_qlty_desc" to min_user;




/* Rate changed Master no need 

CREATE TABLE "min"."df_rate"
               (
		"rate_ix" numeric(18,0) NOT NULL ,
              	"inc_rate" numeric(10,2)  ,
              	"cash_disc_rate" numeric(10,2),
       		 PRIMARY KEY ("rate_ix"));
grant all on "min"."df_rate" to min_user;
*/
//Sale Tax Information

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

 
CREATE TABLE "min"."menu"
               ("menu_ix" numeric(18,0) NOT NULL ,
              "parent_menu_ix" numeric(18,0)  ,
              "item" varchar(50)  ,
              "description" varchar(50)  ,
              "window" varchar(50)  ,
              "parm" varchar(50)  ,
              "appl_id" varchar(50)
       	, PRIMARY KEY ("menu_ix"));

//Account Year

CREATE TABLE "min"."df_acyear"
               (
		"acyear_ix" numeric(18,0) NOT NULL ,              
              	"short_yr" varchar(50)  ,
              	"long_yr" varchar(50)  ,
              	"from_dt" date,
		"to_dt"   date
       	, PRIMARY KEY ("acyear_ix")
	, unique (short_yr));
 
grant all on "min"."df_acyear" to min_user;
 
 
//Fa 
 
CREATE TABLE "min"."tr_fa"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,                     
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "fa_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,                     
                     "pb_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(15)  NOT NULL,
                     "fa_date" date NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)
              , PRIMARY KEY ("fa_ix")
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "prime_book_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_fa" to min_user;

 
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
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(5,0)
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );

 
grant all on "min"."tr_fa_detl" to min_user;

//inword challan st
 
CREATE TABLE  "min"."tr_inchal_st"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"inchal_ix" numeric(18,0) NOT NULL ,
		"co_ix"	numeric(18,0) not null,
		"godown_ix" numeric(18,0),
		"acyear_ix" numeric(18,0) not null,
		"ref_no"    varchar(15),
		"co_no"	    varchar(15),
		"co_dt"	    date  ,
              	"inchal_memono" varchar(15) NOT NULL ,
             	"inchal_memodt" date NOT NULL ,
              	"inchal_rrno" varchar(15)  ,
              	"inchal_rrdt" date  ,
              	"inchal_trname" varchar(50)  ,
              	"inchal_rcptdt" date  ,
		"inchal_tot_wt" numeric(13,3),
		"narration" varchar(250),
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

CREATE UNIQUE INDEX "inchal_memono"
        ON "min"."tr_inchal_st"
        ("inchal_memono","acyear_ix" );

CREATE TABLE "min"."tr_inchal_item_st"
                      ( "inchal_detl_ix" numeric(18,0) NOT NULL ,
			"inchal_ix" numeric(18,0) NOT NULL ,
                     	"inchal_slno" numeric(5,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
			"qlty_from" varchar(15),
                     	"lotno" varchar(15)  ,
                     	"no_of_bales" numeric(10,2)  ,
                     	"no_of_reams" numeric(10,2)  ,
                     	"qlty_qnty" numeric(12,2)
              	, PRIMARY KEY ("inchal_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inchal_ix" ("inchal_ix"
       ) REFERENCES "min"."tr_inchal_st"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inchal_item_st" to min_user; 


//Inword Challan cst

CREATE TABLE "min"."tr_inchal_cst"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"inchal_ix" numeric(18,0) NOT NULL ,
		"co_ix"	numeric(18,0) not null,
		"godown_ix" numeric(18,0),
		"acyear_ix" numeric(18,0) not null,
		"ref_no" 	varchar(15),
		"co_no"	    varchar(15),
		"co_dt"	    date  ,
              	"inchal_memono" varchar(15) NOT NULL ,
             	"inchal_memodt" date NOT NULL ,
              	"inchal_rrno" varchar(15)  ,
              	"inchal_rrdt" date  ,
              	"inchal_trname" varchar(50)  ,
              	"inchal_rcptdt" date  ,
		"inchal_tot_wt" numeric(13,3),
		"narration" varchar(250),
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
 
grant all on "min"."tr_inchal_cst" to min_user;

CREATE UNIQUE INDEX "inchal_memono_cst"
        ON "min"."tr_inchal_cst"
        ("inchal_memono","acyear_ix" );


CREATE TABLE "min"."tr_inchal_item_cst"
                      ( "inchal_detl_ix" numeric(18,0) NOT NULL ,
			"inchal_ix" numeric(18,0) NOT NULL ,
                     	"inchal_slno" numeric(5,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
                     	"lotno" varchar(15)  ,
                     	"no_of_bales" numeric(10,2)  ,
                     	"no_of_reams" numeric(10,2)  ,
                     	"qlty_qnty" numeric(12,2)
              	, PRIMARY KEY ("inchal_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inchal_ix" ("inchal_ix"
       ) REFERENCES "min"."tr_inchal_cst"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inchal_item_cst" to min_user; 


//Delivery Advise
 
CREATE TABLE "min"."tr_dely"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(15)  ,
		"min_stat" varchar(15)  ,
		"dely_ix" numeric(18,0) NOT NULL ,
		"co_ix" numeric(18,0) NOT NULL,
		"godown_ix" numeric(18,0),
		"acyear_ix" numeric(18,0),
                "dely_no" varchar(15) NOT NULL ,
                "dely_dt" date NOT NULL ,
                "cust_ix" numeric(18,0) NOT NULL ,
                "dely_tot_wt" numeric(13,3) NOT NULL ,
		"narration" varchar(250),		
               PRIMARY KEY ("dely_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix")
        REFERENCES "min"."df_cust"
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

grant all on "min"."tr_dely" to min_user;

CREATE UNIQUE INDEX "dely_no"
        ON "min"."tr_dely"
        ("dely_no","acyear_ix" );
 


CREATE TABLE "min"."tr_dely_item"
                      (
			"dely_detl_ix" numeric(18,0), 
			"dely_ix" numeric(18,0) NOT NULL ,
                     	"item_slno" numeric(5,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
			"inchal_detl_ix" numeric(18,0),                     	
                     	"dely_item_no_of_bales" numeric(10,2)  ,
                     	"dely_item_no_of_reams" numeric(10,2)  ,
                     	"dely_item_qnty" numeric(12,2)
              , PRIMARY KEY ("dely_detl_ix" )
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
	, FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix"
       ) REFERENCES "min"."tr_inchal_item_st"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dely_ix" ("dely_ix"
       ) REFERENCES "min"."tr_dely"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_dely_item" to min_user; 


//Invoicing
 
CREATE TABLE "min"."tr_inv"
                      (
			"min_uid" varchar(50) NOT NULL DEFAULT current user,
			"min_mid" varchar(15)  ,
			"min_stat" varchar(15)  ,
			"inv_ix" numeric(18,0) NOT NULL ,
			"co_ix" numeric(18,0) not null,
			"godown_ix" numeric(18,0),
			"acyear_ix" numeric(18,0) not null,
                     	"inv_no" varchar(25) NOT NULL ,
                     	"inv_dt" date NOT NULL ,
                     	"dely_ix" numeric(18,0) NOT NULL ,
                     	"cust_ix" numeric(18,0) NOT NULL ,
			"pb_ix"	  numeric(18,0),
			"fa_ix"   numeric(18,0),
                     	"inv_due_dt" date  ,
			"oct_rate" numeric(10,2),
			"oct_amt" numeric(10,2),
                     	"inv_inc_rate" numeric(10,2)  ,
                     	"inv_inc_amt" numeric(10,2)  ,
                     	"inv_cd_rate" numeric(10,2)  ,
                     	"inv_cd_amt" numeric(10,2)  ,
                     	"st_ix" numeric(18,0)  ,
                     	"inv_st_rate" numeric(10,2)  ,
                     	"inv_st_amt" numeric(10,2)  ,
                     	"inv_cst_rate" numeric(10,2)  ,
                     	"inv_cst_amt" numeric(10,2)  ,
                     	"inv_ro_amt" numeric(10,2)  ,
                     	"inv_nett_amt" numeric(15,2)  ,
                     	"aradj_type" varchar(10)  ,
                     	"aradj_ix" numeric(18,0),
			"oldaradj_ix" numeric(18,0),
			"narration" varchar(250)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "st_ix" ("st_ix"
       ) REFERENCES "min"."df_st"
       ON DELETE  RESTRICT
	, FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
	, FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dely_ix" ("dely_ix"
       ) REFERENCES "min"."tr_dely"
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
 
grant all on "min"."tr_inv" to min_user;

CREATE UNIQUE INDEX "inv_no"
        ON "min"."tr_inv"
        ("inv_no","acyear_ix" );
 
CREATE TABLE "min"."tr_inv_item"
                      (
			"inv_detl_ix" numeric(18,0) NOT NULL ,
			"inv_ix" numeric(18,0) NOT NULL ,
                     	"item_slno" numeric(18,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
                     	"inchal_detl_ix" numeric(18,0), 
                     	"inv_item_no_of_bales" numeric(10,2)  ,
                     	"inv_item_no_of_reams" numeric(10,2)  ,
                     	"inv_item_qnty" numeric(10,2)  ,
                     	"inv_item_rate" numeric(10,2) NOT NULL ,
                     	"inv_item_amt" numeric(12,2) NOT NULL ,
                     	"inv_special_discount_rate" numeric(10,2)  ,
                     	"inv_special_discount_amt" numeric(10,2)  ,
                     	"inv_assessable_value" numeric(10,2)  ,
                     	"inv_excise_amt" numeric(10,2)  ,
                     	"inv_cess_amt" numeric(10,2)
              , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
	, FOREIGN KEY "inchal_detl_ix" ("inchal_detl_ix"
       ) REFERENCES "min"."tr_inchal_item_st"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_inv"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_inv_item" to min_user;




//Cust Offtake
CREATE TABLE "min"."tr_cst_oftk"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"cst_oftk_ix" numeric(18,0) NOT NULL ,
		"co_ix"  numeric(18,0) not null,
		"cust_ix" numeric(18,0) NOT NULL ,
             	"qlty_ix" numeric(18,0)  ,
              	"qnty" numeric(13,2)  ,
              	"trn_date" date  ,
        PRIMARY KEY ("cst_oftk_ix")
	,FOREIGN KEY "cust_ix" ("cust_ix")
       	 REFERENCES "min"."df_cust"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "qlty_ix" ("qlty_ix")
       	 REFERENCES "min"."df_qlty"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	
       	);
grant all on "min"."tr_cst_oftk" to min_user; 

//Table name changed from tr_rcpt to tr_rcpt_cst

CREATE TABLE "min"."tr_rcpt_cst"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
                     "rcpt_dt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)	,
		     "chq_no"	  varchar(15),	
		     "ac_ix"      numeric(18,0) NOT NULL ,		
                     "rcpt_no" varchar(15)
              , PRIMARY KEY ("rcpt_ix")
       , FOREIGN KEY "bankac_ix" ("bankac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
	, FOREIGN KEY "ac_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_rcpt_cst" to min_user;

CREATE UNIQUE INDEX "rcpt_no_cst"
        ON "min"."tr_rcpt_cst"
        ("rcpt_no","acyear_ix" ); 

 
CREATE TABLE "min"."tr_rcpt_cst_detl"
                      ("rcpt_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "rcpt_slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0)  ,
                     "adj_amt" numeric(13,2) NOT NULL ,
                     "aradj_type" varchar(10)
              , PRIMARY KEY ("rcpt_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_cst"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_rcpt_cst_detl" to min_user;

CREATE TABLE "min"."tr_rcpt_cst_chq_detl"
                      ("chq_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "chq_slno" numeric(5,0) NOT NULL ,
                     "chq_no" varchar(50)  ,
		     "inst_type" varchar(10)  ,	
                     "chq_dt" date  ,
                     "drawee_bank" varchar(50)  ,
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_cst"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_rcpt_cst_chq_detl" to min_user;

CREATE TABLE "min"."tr_rcpt_st"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
                     "rcpt_dt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)	,
		     "chq_no"	  varchar(15),	
                     "rcpt_no" varchar(15)
              , PRIMARY KEY ("rcpt_ix")
       , FOREIGN KEY "bankac_ix" ("bankac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );

CREATE UNIQUE INDEX "rcpt_no_st"
        ON "min"."tr_rcpt_st"
        ("rcpt_no","acyear_ix" ); 
 
CREATE TABLE "min"."tr_rcpt_st_detl"
                      ("rcpt_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "rcpt_slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0)  ,
                     "adj_amt" numeric(13,2) NOT NULL ,
                     "aradj_type" varchar(10)
              , PRIMARY KEY ("rcpt_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_st"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_rcpt_st_detl" to min_user;

CREATE TABLE "min"."tr_rcpt_st_chq_detl"
                      ("chq_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "chq_slno" numeric(5,0) NOT NULL ,
                     "chq_no" varchar(50)  ,
                     "chq_dt" date  ,
                     "drawee_bank" varchar(50)  ,
		     "inst_type" varchar(10)  ,	
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt_st"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_rcpt_st_chq_detl" to min_user;

//Credit Note

CREATE TABLE "min"."tr_crnt"
                 (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,
		"min_mid" varchar(50)  ,
		"min_stat" varchar(50)  ,
		"crnt_ix" numeric(18,0) NOT NULL,
		"co_ix" numeric(18,0) not null,
		"fa_ix" numeric(18,0),
		"pb_ix" numeric(18,0),
		"acyear_ix" numeric(18,0) ,
                "crnt_no" varchar(15)  ,
                "crnt_dt" date NOT NULL ,
                "cust_ix" numeric(18,0) NOT NULL ,
		"drac_ix" numeric(18,0) NOT NULL,
                "qlty_ix" numeric(18,0)  ,
                "no_of_bales" numeric(10,2)  ,
                "no_of_reams" numeric(10,2)  ,
                "tot_wt" numeric(12,2)  ,
                "particulars" varchar(500)  ,
                "amt" numeric(15,2) NOT NULL ,
                "aradj_type" varchar(15)  ,
                "aradj_ix" numeric(18,0) NOT NULL ,
		"godown_ix" numeric(18,0)
               PRIMARY KEY ("crnt_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix")
        REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "qlty_ix" ("qlty_ix")
        REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
	, FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
	, FOREIGN KEY "drac_ix" ("drac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_crnt" to min_user;

CREATE UNIQUE INDEX "crnt_no"
        ON "min"."tr_crnt"
        ("crnt_no","acyear_ix" ); 


//Debit note
 
CREATE TABLE "min"."tr_drnt"
                      (
			"min_uid" varchar(50) NOT NULL DEFAULT current user,
			"min_mid" varchar(50)  ,
			"min_stat" varchar(50)  ,
			"drnt_ix" numeric(18,0) NOT NULL ,
			"co_ix" numeric(18,0) not null,
			"fa_ix" numeric(18,0),
			"pb_ix" numeric(18,0),
			"acyear_ix" numeric(18,0) ,
                     	"drnt_no" varchar(15)  ,
                     	"drnt_dt" date NOT NULL ,
                     	"cust_ix" numeric(18,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0)  ,
			"crac_ix" numeric(18,0) NOT NULL,
                     	"no_of_bales" numeric(10,2)  ,
                     	"no_of_reams" numeric(10,2)  ,
                     	"tot_wt" numeric(12,2)  ,
                     	"particulars" varchar(500)  ,
                     	"amt" numeric(15,2) NOT NULL ,
                     	"aradj_type" varchar(15) NOT NULL ,
                     	"aradj_ix" numeric(18,0) NOT NULL, 
			"godown_ix" numeric(18,0)
              , PRIMARY KEY ("drnt_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
	, FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
	, FOREIGN KEY "drac_ix" ("crac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
grant all on "min"."tr_drnt" to min_user;

CREATE UNIQUE INDEX "drnt_no"
        ON "min"."tr_drnt"
        ("drnt_no","acyear_ix" ); 

//For Opening Balance
 
CREATE TABLE "min"."tr_opbl"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "opbl_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "acyear_ix" numeric(18,0)  ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "opbl_docno" varchar(15) NOT NULL ,
                     "opbl_doctype" varchar(15) NOT NULL ,
                     "opbl_docdt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,
                     "amt" numeric(13,2) NOT NULL ,
                     "aradj_type" varchar(10) NOT NULL ,
                     "aradj_ix" numeric(18,0) NOT NULL
              , PRIMARY KEY ("opbl_ix")
       , FOREIGN KEY "ac_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
grant all on  "min"."tr_opbl" to min_user;

CREATE UNIQUE INDEX "opbl_docno"
        ON "min"."tr_opbl"
        ("opbl_docno","acyear_ix" ); 


CREATE TABLE "minsys"."min_const"
               (
		"const_ix"  numeric(18,0) NOT NULL,
		"const_user" varchar(50) NOT NULL ,
              	"const_name" varchar(50) NOT NULL ,
              	"const_value" varchar(50)  ,
              	"const_default" varchar(50)  ,
              	"const_remarks" varchar(100)
	       , PRIMARY KEY ("const_ix"));
grant select on  "minsys"."min_const" to min_user;

 
CREATE TABLE "minsys"."min_seq"
               ("seq_name" varchar(30) NOT NULL ,
              "seq_value" numeric(18,0) NOT NULL
       , PRIMARY KEY ("seq_name"));
 
grant select on  "minsys"."min_seq" to min_user; 

//view for  st Adj.

drop view vdf_adjix; 

create view vdf_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,inv_no,inv_dt,inv_nett_amt,'1'
		from min.tr_inv
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_st key join tr_rcpt_st_detl
	union all
	select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2'		from min.tr_drnt
	
	union all
	select co_ix,cust_ix,aradj_ix,opbl_docno,opbl_docdt,amt ,'0'
		from min.tr_opbl
	
	);

grant all on vdf_adjix to min_user;

/* removed from vdf_adjix 
	union all
	select co_ix,cust_ix,aradj_ix,crnt_no||'/'||slno,crnt_dt,adj_amt * -1.0,'5'
		from min.tr_crnt key join tr_crnt_detl
*/




CREATE TABLE "min"."tr_cst_bill"
                     ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "acyear_ix" numeric(18,0)  ,           
		     "doc_no" varchar(15) NOT NULL ,
                     "doc_type" varchar(15) NOT NULL ,
                     "doc_dt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,
                     "amt" numeric(13,2) NOT NULL ,
                     "aradj_type" varchar(10) ,
		     "decl_form_no" varchar(10) ,	
                     "aradj_ix" numeric(18,0) NOT NULL
              , PRIMARY KEY ("bill_ix")       
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT       
       );
grant all on  "min"."tr_cst_bill" to min_user;

CREATE TABLE "min"."tr_cst_bill_detl"
                      ("bill_detl_ix" numeric(18,0) NOT NULL ,
                     "bill_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(5,0)  ,
                     "qlty_ix" numeric(18,0)  ,
                     "qnty" numeric(10,2)
              , PRIMARY KEY ("bill_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("bill_ix"
       ) REFERENCES "min"."tr_cst_bill"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_cst_bill" to min_user;

// View for cst adj

create view vdf_cst_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1'
		from min.tr_cst_bill
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_cst key join tr_rcpt_cst_detl
	);
grant all on vdf_cst_adjix to min_user;


//indent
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



create table df_intt_slab
( min_uid		varchar(50) NOT NULL DEFAULT current user,
  min_mid		varchar(50),
  min_stat		varchar(50),
  intt_slab_ix	numeric(18,0) not null,
  co_ix			numeric(18,0),	
  days			numeric(5,0) not null,
  cd_wrbk_perc	numeric(5,2) not null,
  intt_perc		numeric(5,2) not null,
  unique			(co_ix, days),
  primary key	(intt_slab_ix),
  foreign key 	(co_ix) references df_co(co_ix)
)
;
grant all on df_intt_slab to min_user
;

//drop table tr_intt
//; 
create table tr_intt
( min_uid		varchar(50) NOT NULL DEFAULT current user,
  intt_ix		numeric(18,0) not null,
  slno			numeric(5,0),
  drnt_ix		numeric(18,0),
  inv_ix			numeric(18,0),
  rcpt_detl_ix	numeric(18,0),
  type			char(1), //	C=CashDiscWriteBack, O=OverdueIntt
  rate			numeric(5,2),
  days			numeric(5,0),
  chgbl_amt		numeric(12,2),
  amt				numeric(12,2),
  ro_amt			numeric(4,2),
  primary key	(intt_ix),
  foreign key 	(drnt_ix) references tr_drnt(drnt_ix),
  foreign key 	(inv_ix) references tr_inv(inv_ix),
  foreign key 	(rcpt_detl_ix) references tr_rcpt_st_detl(rcpt_detl_ix)
)
;
grant all on tr_intt to min_user
;


drop view vti_itld
;
create view vti_itld 
as
select 	1	as rec_iss,
			ch.co_ix,
			ch.godown_ix,
			cd.qlty_ix,
			ch.inchal_rcptdt			as itld_dt,
			ch.inchal_memodt			as xitld_dt,
			ch.inchal_memono			as ref_no,
		 	isnull(cd.qlty_qnty,0)	as qnty,
			isnull(cd.no_of_bales,0)as bales,
			isnull(cd.no_of_reams,0)as reams,
			cd.inchal_ix				as doc_hdr_ix,
			cd.inchal_detl_ix			as doc_detl_ix,
			'tr_inchal_item_st'		as source,
			0								as cust_ix
	from	min.tr_inchal_item_st	cd,
			min.tr_inchal_st			ch
	where	cd.inchal_ix = ch.inchal_ix
union all
select 	2	as rec_iss,
			cn.co_ix,
			cn.godown_ix,
			cn.qlty_ix,
			cn.crnt_dt,
			cn.crnt_dt,
			cn.crnt_no,
		 	isnull(cn.tot_wt,0),			
			isnull(cn.no_of_bales,0),
			isnull(cn.no_of_reams,0),
			cn.crnt_ix,
			0,
			'tr_crnt',
			cn.cust_ix					
	from	min.tr_crnt	cn
union all
select 	5	as rec_iss,
			ih.co_ix,
			ih.godown_ix,
			id.qlty_ix,
			ih.inv_dt,
			ih.inv_dt,
			ih.inv_no,
		 	- isnull(id.inv_item_qnty,0),
			- isnull(id.inv_item_no_of_bales,0),
			- isnull(id.inv_item_no_of_reams,0),
			id.inv_ix,
			id.inv_detl_ix,
			'tr_inv_item',
			ih.cust_ix
	from	min.tr_inv_item	id,
			min.tr_inv			ih
	where	id.inv_ix = ih.inv_ix
union all
select 	6	as rec_iss,
			dn.co_ix,
			dn.godown_ix,
			dn.qlty_ix,
			dn.drnt_dt,
			dn.drnt_dt,
			dn.drnt_no,
		 	- isnull(dn.tot_wt,0),
			- isnull(dn.no_of_bales,0),
			- isnull(dn.no_of_reams,0),
			dn.drnt_ix,
			0,
			'tr_drnt',
			dn.cust_ix
	from	min.tr_drnt	dn;



============================================================================= 


