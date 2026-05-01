//credit note

drop table "min"."tr_crnt";

CREATE TABLE "min"."tr_crnt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "crnt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "crnt_no" varchar(15)  ,
                     "crnt_dt" date NOT NULL ,
		     "mill_ref_no" varchar(15)  ,
		     "mill_ref_dt" date,	
		     "acyear_ix"  numeric(18,0),	
                     "cust_ix" numeric(18,0) NOT NULL ,
                     "drac_ix" numeric(18,0) NOT NULL ,
                     "qlty_ix" numeric(18,0)  ,
                     "no_of_bales" numeric(10,2)  ,
                     "no_of_reams" numeric(10,2)  ,
                     "tot_wt" numeric(12,2)  ,
                     "particulars" varchar(500)  ,
                     "amt" numeric(15,2) NOT NULL ,
                     "godown_ix" numeric(18,0)  
              , PRIMARY KEY ("crnt_ix")
       , FOREIGN KEY "drac_ix" ("drac_ix"
       ) REFERENCES "min"."df_ac"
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
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_crnt" to min_user;

drop table "min"."tr_crnt_detl";
 
CREATE TABLE "min"."tr_crnt_detl"
                      ("crnt_ix" numeric(18,0) NOT NULL ,
                     "crnt_detl_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0) NOT NULL ,
                     "adj_amt" numeric(12,2) NOT NULL ,
                     "adj_date" date  ,
                     "particulars" varchar(50)
              , PRIMARY KEY ("crnt_detl_ix")
       , FOREIGN KEY "crno_ix" ("crnt_ix"
       ) REFERENCES "min"."tr_crnt"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_crnt_detl" to min_user;
 

//debit  note
drop table "min"."tr_drnt";

CREATE TABLE "min"."tr_drnt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "drnt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "drnt_no" varchar(15)  ,
                     "drnt_dt" date NOT NULL ,
	             "mill_ref_no" varchar(15)  ,
		     "mill_ref_dt" date,	
		     "acyear_ix"  numeric(18,0),	
                     "cust_ix" numeric(18,0) NOT NULL ,
                     "crac_ix" numeric(18,0) NOT NULL ,
                     "qlty_ix" numeric(18,0)  ,
                     "no_of_bales" numeric(10,2)  ,
                     "no_of_reams" numeric(10,2)  ,
                     "tot_wt" numeric(12,2)  ,
                     "particulars" varchar(500)  ,
                     "amt" numeric(15,2) NOT NULL ,
                     "godown_ix" numeric(18,0)  
              , PRIMARY KEY ("drnt_ix")
       , FOREIGN KEY "crac_ix" ("crac_ix"
       ) REFERENCES "min"."df_ac"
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
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
 
grant all on "min"."tr_drnt" to min_user;
 
drop table "min"."tr_drnt_detl";

CREATE TABLE "min"."tr_drnt_detl"
                      ("drnt_ix" numeric(18,0) NOT NULL ,
                     "drnt_detl_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0) NOT NULL ,
                     "adj_amt" numeric(12,2) NOT NULL ,
                     "adj_date" date  ,
                     "particulars" varchar(50)
              , PRIMARY KEY ("drnt_detl_ix")
       , FOREIGN KEY "drnt_ix" ("drnt_ix"
       ) REFERENCES "min"."tr_drnt"
       ON DELETE  RESTRICT
       );
 grant all on "min"."tr_drnt_detl" to min_user;

ALTER TABLE "min"."tr_purch" ADD "pb_ix" numeric(18,0);
 

