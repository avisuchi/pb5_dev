//drop table  "min"."df_st";

//drop table "min"."tr_chal_inv";

//drop table "min"."tr_chal_inv_detl";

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


CREATE TABLE "min"."tr_chal_inv"
                      (
			"min_uid" varchar(50) NOT NULL DEFAULT current user,
			"min_mid" varchar(15)  ,
			"min_stat" varchar(15)  ,
			"inv_ix" numeric(18,0) NOT NULL ,
			"co_ix" numeric(18,0) not null,
			"godown_ix" numeric(18,0),			
			"chal_no" varchar(50)  ,
                     	"chal_dt" date  ,
                     	"inv_no" varchar(50)  ,
                     	"inv_dt" date  ,
			"dely_dt" date  ,
			"chal_inv" varchar(50) ,                     	
                     	"cust_ix" numeric(18,0) NOT NULL ,
			"pb_ix"	  numeric(18,0),
			"fa_ix"   numeric(18,0),			
			"desp_mode" varchar(50)  ,
			"wag_lry_no" varchar(50)  ,
			"rr_lr_no" varchar(50)  ,
			"egp_no" varchar(50)  ,
			"desp_from" varchar(150)  ,
			"destination" varchar(250)  ,
			"freight_amt" numeric(12,2),
			"st_ix" numeric(18,0),
			"st_rate" numeric(10,2)  ,
                     	"st_amt" numeric(10,2)  ,
                     	"st_sc_rate" numeric(10,2)  ,
                     	"st_sc_amt" numeric(10,2)  ,
			"col_1_title" varchar(50) ,
			"col_1_basis" varchar(15) ,
			"col_1_rate"  numeric(10,2),
			"add_ded_1"  varchar(15),
			"col_1_amt"  numeric(10,2),
			"col_2_title" varchar(50) ,
			"col_2_basis" varchar(15) ,
			"col_2_rate"  numeric(10,2),
			"add_ded_2"  varchar(15),
			"col_2_amt"  numeric(10,2),
			"col_3_title" varchar(50) ,
			"col_3_basis" varchar(15) ,
			"col_3_rate"  numeric(10,2),
			"add_ded_3"  varchar(15),
			"col_3_amt"  numeric(10,2),
			"col_4_title" varchar(50) ,
			"col_4_basis" varchar(15) ,
			"col_4_rate"  numeric(10,2),
			"add_ded_4"  varchar(15),
			"col_4_amt"  numeric(10,2),
			"tot_qnty"   numeric(12,3),
			"matl_value" numeric(12,2),
			"ro_amt"     numeric(5,2),
			"pay_due_dt" date,
			"bill_amt"  numeric(12,2),
			"adj_detl" varchar(50) ,
			"adj_amt"  numeric(12,2),
                     	"adj_ix" numeric(18,0),
			"oldadj_ix" numeric(18,0),
			"narration" varchar(250)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_ac"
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
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	);
 
grant all on "min"."tr_chal_inv" to min_user;


 
CREATE TABLE "min"."tr_chal_inv_detl"
                      (
			"inv_detl_ix" numeric(18,0) NOT NULL ,
			"inv_ix" numeric(18,0) NOT NULL ,
                     	"slno" numeric(18,0) NOT NULL ,
                     	"qlty_ix" numeric(18,0) NOT NULL ,
                     	"purch_detl_ix" numeric(18,0),
			"indent_detl_ix" numeric(18,0), 
                     	"no_of_bales" numeric(10,2)  ,
                     	"no_of_reams" numeric(10,2)  ,
                     	"qnty" numeric(10,2)  ,
                     	"rate_1" numeric(10,2)  ,
			"rate_1_basis" varchar(50) ,
                     	"amt_1" numeric(12,2)  ,
			"rate_2" numeric(10,2)  ,
			"rate_2_basis" varchar(50) ,
                     	"amt_2" numeric(12,2)  ,
                     	"chal_inv" varchar(50) ,
			"itld_ix"  numeric(18,0)
              , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
	, FOREIGN KEY "purch_detl_ix" ("purch_detl_ix"
       ) REFERENCES "min"."tr_purch_detl"
       ON DELETE  RESTRICT
       , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_chal_inv"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_chal_inv_detl" to min_user;
