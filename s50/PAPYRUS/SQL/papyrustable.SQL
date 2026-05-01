//company info

CREATE TABLE "min"."df_co"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"co_ix" numeric(18,0) NOT NULL ,
             	"co_cd" varchar(15)  ,
             	"co_title" varchar(50) NOT NULL ,
		"itax"	varchar(50),
		"stax"  varchar(50),
             	"address" varchar(200)  ,
             	"notes" varchar(500),
		unique	(co_cd),
       		PRIMARY KEY ("co_ix"));
		
grant all on "min"."df_co" to min_user;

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

//Mill Information

CREATE TABLE "min"."df_mill"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"mill_ix" numeric(18,0) NOT NULL ,
             	"mill_cd" varchar(15)  ,
             	"mill_title" varchar(50) NOT NULL ,		
		unique	(mill_cd),
       		PRIMARY KEY ("mill_ix"));
		
grant all on "min"."df_mill" to min_user;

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
              	"gsm" numeric(4,0) NOT NULL ,
		"ream_real" varchar(15) NOT NULL ,
              	"size1" numeric(6,2) ,
		"size2" numeric(6,2) ,
              	"ream_wt" numeric(8,3)  ,
              	"mill_code" varchar(15) NOT NULL ,
		"rate_pmt" numeric(10,2) NOT NULL ,
              	"qlty_group_ix" numeric(18,0) NOT NULL ,              	
              	"mill_ix"	numeric(18,0) NOT NULL ,
              	 FOREIGN KEY "qlty_group_ix" ("qlty_group_ix") 
		 REFERENCES "min"."df_qlty_group"
       		 ON DELETE  RESTRICT,
		FOREIGN KEY "mill_ix" ("mill_ix") 
		 REFERENCES "min"."df_mill"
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



//Account Head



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





/

 
CREATE TABLE "min"."menu"
               ("menu_ix" numeric(18,0) NOT NULL ,
              "parent_menu_ix" numeric(18,0)  ,
              "item" varchar(50)  ,
              "description" varchar(50)  ,
              "window" varchar(50)  ,
              "parm" varchar(50)  ,
              "appl_id" varchar(50)
       	, PRIMARY KEY ("menu_ix"));


 
 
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

//Receipt entry

CREATE TABLE "min"."tr_rcpt"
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
                     "rcpt_no" varchar(15),
		     "stmt_no" 	varchar(15)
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
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_rcpt" to min_user;

CREATE UNIQUE INDEX "rcpt_no"
        ON "min"."tr_rcpt"
        ("rcpt_no","acyear_ix" ); 
 
CREATE TABLE "min"."tr_rcpt_detl"
                      ("rcpt_detl_ix" numeric(18,0) NOT NULL ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "rcpt_slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0)  ,
                     "adj_amt" numeric(13,2) NOT NULL 
              , PRIMARY KEY ("rcpt_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_rcpt_detl" to min_user;

CREATE TABLE "min"."tr_rcpt_chq_detl"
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
       ) REFERENCES "min"."tr_rcpt"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_rcpt_chq_detl" to min_user;


//payment entry

CREATE TABLE "min"."tr_pymt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
                     "pymt_dt" date NOT NULL ,
                     "supp_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)	,
		     "chq_no"	  varchar(15),	
                     "pymt_no" varchar(15)
              , PRIMARY KEY ("pymt_ix")
       , FOREIGN KEY "bankac_ix" ("bankac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cust_ix" ("supp_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_pymt" to min_user;

CREATE UNIQUE INDEX "pymt_no"
        ON "min"."tr_pymt"
        ("pymt_no","acyear_ix" ); 
 
CREATE TABLE "min"."tr_pymt_detl"
                      ("pymt_detl_ix" numeric(18,0) NOT NULL ,
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "pymt_slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0)  ,
                     "adj_amt" numeric(13,2) NOT NULL 
              , PRIMARY KEY ("pymt_detl_ix")
       , FOREIGN KEY "pymt_ix" ("pymt_ix"
       ) REFERENCES "min"."tr_pymt"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_pymt_detl" to min_user;

CREATE TABLE "min"."tr_pymt_chq_detl"
                      ("chq_detl_ix" numeric(18,0) NOT NULL ,
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "chq_slno" numeric(5,0) NOT NULL ,
                     "chq_no" varchar(50)  ,
                     "chq_dt" date  ,                     
		     "inst_type" varchar(10)  ,	
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "pymt_ix" ("pymt_ix"
       ) REFERENCES "min"."tr_pymt"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_pymt_chq_detl" to min_user;

//view for it_ld

drop view vti_itld
;
create view min.vti_itld 
as
select 			1			as rec_iss,
			ph.co_ix		as co_ix,
			ph.godown_ix		as godown_ix,
			pd.qlty_ix		as qlty_ix,
			ph.recvd_date		as itld_dt,
			ph.recvd_date		as xitld_dt,
			ph.docno		as ref_no,
		 	isnull(pd.qnty,0)	as qnty,
			isnull(pd.no_of_bale,0)as bales,
			isnull(pd.no_of_ream,0)as reams,
			pd.purch_ix		as doc_hdr_ix,
			pd.purch_detl_ix	as doc_detl_ix,
			'tr_purch_detl'		as source,
			ph.suppl_ix		as cust_ix
	from	min.tr_purch_detl	pd,
		min.tr_purch		ph
	where	pd.purch_ix = ph.purch_ix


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

select 			5	as rec_iss,
			ih.co_ix,
			ih.godown_ix,
			id.qlty_ix,
			ih.chal_dt,
			ih.dely_dt,
			ih.chal_no,
		 	- isnull(id.qnty,0),
			- isnull(id.no_of_bales,0),
			- isnull(id.no_of_reams,0),
			id.inv_ix,
			id.inv_detl_ix,
			'tr_inv_detl',
			ih.cust_ix
	from	min.tr_chal_inv_detl	   id,
			min.tr_chal_inv ih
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



;

grant all on min.vti_itld  to min_user;





============================================================================= 


