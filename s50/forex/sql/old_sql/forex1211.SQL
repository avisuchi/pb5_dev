CREATE TABLE "min"."df_ac"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ac_ix" numeric(20,0) NOT NULL ,
              "ac_cd" varchar(15)  ,
              "ac_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "phone" varchar(50)  ,
              "fax" varchar(50)  ,
              "itax" varchar(50)  ,
              "stax" varchar(200)  ,
              "ac_type" char(10)  ,
              "acsl_gr_ix" numeric(20,0)  ,
              "co_ix" numeric(20,0)  ,
              "print_pos" numeric(10,4)  ,
              "notes" varchar(500)  ,
              "licence_no" varchar(50)  ,
              "agt_cr_limit_amt" numeric(14,2)  ,
              "agt_cr_limit_day" numeric(7,0)  ,
              "agt_comm_rt_cn" numeric(9,2)  ,
              "agt_comm_rt_tc" numeric(9,2)  ,
              "cust_comm_rt" numeric(9,2)
       , PRIMARY KEY ("ac_ix"));
 
CREATE UNIQUE INDEX "ac_cd"
        ON "min"."df_ac"
        ("ac_cd" );
 
CREATE UNIQUE INDEX "ac_title"
        ON "min"."df_ac"
        ("ac_title" );

CREATE TABLE "min"."df_co"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "co_ix" numeric(20,0) NOT NULL ,
              "co_cd" varchar(15)  ,
              "co_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)  ,
              "itax" varchar(50)  ,
              "stax" varchar(200)  ,
              "licence_no" varchar(50)
       , PRIMARY KEY ("co_ix"));
 
CREATE UNIQUE INDEX "df_co unique (co_cd)"
        ON "min"."df_co"
        ("co_cd" );
 
CREATE UNIQUE INDEX "df_co unique (co_title)"
        ON "min"."df_co"
        ("co_title" );
 
CREATE TABLE "min"."df_country"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "country" varchar(100) NOT NULL ,
              "nationality" varchar(100)
       , PRIMARY KEY ("country"));
 
CREATE UNIQUE INDEX "country"
        ON "min"."df_country"
        ("country" );
 
CREATE TABLE "min"."df_currency"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "currency_ix" numeric(20,0) NOT NULL ,
                     "currency_cd" varchar(20)  ,
                     "currency_title" varchar(50)  ,
                     "currency_country" varchar(50)  ,
                     "tc_exists" varchar(3)  ,
                     "notes" varchar(500)  ,
                     "cn_sale_ac_ix" numeric(20,0)  ,
                     "tc_sale_ac_ix" numeric(20,0)  ,
                     "cn_purch_ac_ix" numeric(20,0)  ,
                     "tc_purch_ac_ix" numeric(20,0)  ,
                     "cn_stmt_ac_ix" numeric(20,0)  ,
                     "tc_stmt_ac_ix" numeric(20,0)
              , PRIMARY KEY ("currency_ix")
       , FOREIGN KEY "fk1_currency_ix" ("cn_sale_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk2_currency_ix" ("tc_sale_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk3_currency_ix" ("cn_purch_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk4_currency_ix" ("tc_purch_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk5_currency_ix" ("cn_stmt_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk6_currency_ix" ("tc_stmt_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "currency_cd"
        ON "min"."df_currency"
        ("currency_cd" );
 
CREATE UNIQUE INDEX "currency_title"
        ON "min"."df_currency"
        ("currency_title" );
 
CREATE TABLE "min"."df_currency_exrate"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "exrate_ix" numeric(20,0) NOT NULL ,
                     "currency_ix" numeric(20,0) NOT NULL ,
                     "tc_cn" varchar(3)  ,
                     "exrate_dt" date  ,
                     "exrate_sale" numeric(10,3)  ,
                     "exrate_purch" numeric(10,3)  ,
                     "exrate_remit" numeric(10,3)  ,
                     "notes" varchar(500)  ,
                     "exrate_unit" numeric(9,2)
              , PRIMARY KEY ("exrate_ix")
       , FOREIGN KEY "fk1_currency_ix" ("currency_ix"
       ) REFERENCES "min"."df_currency"
       ON DELETE  RESTRICT
       );
 
CREATE TABLE "min"."df_sale_exe"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "sale_exe_ix" numeric(20,0) NOT NULL ,
              "sale_exe_cd" varchar(15)  ,
              "sale_exe_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("sale_exe_ix"));
 
CREATE UNIQUE INDEX "sale_exe_cd"
        ON "min"."df_sale_exe"
        ("sale_exe_cd" );
 
CREATE UNIQUE INDEX "sale_exe_title"
        ON "min"."df_sale_exe"
        ("sale_exe_title" );
 
CREATE TABLE "min"."df_tcno"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "currency_ix" numeric(20,0)  ,
                     "tcno_ix" numeric(20,0) NOT NULL ,
                     "tc_preffix" varchar(10)  ,
                     "tc_fr_no" varchar(20)  ,
                     "tc_to_no" varchar(20)  ,
                     "tc_denomination" numeric(9,2)  ,
                     "tc_qnty" numeric(9,2)  ,
                     "bank_ref_no" varchar(50)  ,
                     "bank_ref_dt" date  ,
                     "notes" varchar(500)
              , PRIMARY KEY ("tcno_ix")
       , FOREIGN KEY "fk_tcno_curry_ix" ("currency_ix"
       ) REFERENCES "min"."df_currency"
       ON DELETE  RESTRICT
       );
 
CREATE  INDEX "tc_from_no_tcno"
        ON "min"."df_tcno"
        ("tc_preffix" ,
       "tc_fr_no" );
 
CREATE  INDEX "tc_to_no_tcno"
        ON "min"."df_tcno"
        ("tc_preffix" ,
       "tc_to_no" );
 
CREATE TABLE "min"."tr_currency_exrate"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "exrt_ix" numeric(20,0) NOT NULL ,
                     "exrate_ix" numeric(20,0) NOT NULL ,
                     "currency_ix" numeric(20,0) NOT NULL ,
                     "tc_cn" varchar(3)  ,
                     "exrate_dt" timestamp  ,
                     "exrate_sale" numeric(10,3)  ,
                     "exrate_purch" numeric(10,3)  ,
                     "exrate_remit" numeric(10,3)  ,
                     "exrate_unit" numeric(9,2)  ,
                     "notes" varchar(500)
              , PRIMARY KEY ("exrt_ix")
       , FOREIGN KEY "df_currency_exrate" ("exrate_ix"
       ) REFERENCES "min"."df_currency_exrate"
       ON DELETE  RESTRICT
       );

CREATE TABLE "min"."tr_purch"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "purch_ix" numeric(20,0) NOT NULL ,
                     "co_ix" numeric(20,0)  ,
                     "purch_type" varchar(20)  ,
                     "docno" varchar(20) NOT NULL ,
                     "docdt" date  ,
                     "agent_ix" numeric(20,0)  ,
							"dealer_ix" numeric(18,0),
                     "cust_ix" numeric(20,0)  ,
                     "cust_name" varchar(50)  ,
                     "cust_address" varchar(200)  ,
                     "cust_nationality" varchar(50)  ,
                     "pass_no" varchar(20)  ,
                     "pass_issu_dt" date  ,
                     "pass_issu_place" varchar(50)  ,
                     "pass_valid_upto" date  ,
                     "ag_tot_comm_amt" numeric(17,2)  ,
                     "cust_tot_comm_amt" numeric(17,2)  ,
                     "tot_examt_value" numeric(17,2)  ,
                     "tot_amt" numeric(17,2)  ,
                     "notes" varchar(500)  ,
                     "fa_ix" numeric(20,0)  ,
                     "pb_ix" numeric(20,0)  ,
                     "adj_ix" numeric(20,0)  ,
                     "chq_details" varchar(200)  ,
                     "chq_no" varchar(20)  ,
                     "acyear_ix" numeric(20,0) NOT NULL ,
                     "purch_exe_ix" numeric(20,0)
              , PRIMARY KEY ("purch_ix")
       , FOREIGN KEY "fk_12" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk2_pslexe_ix" ("purch_exe_ix"
       ) REFERENCES "min"."df_sale_exe"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "tr_purch UNIQUE (acyear_ix,docno)"
        ON "min"."tr_purch"
        ("docno" ,
       "acyear_ix" );

CREATE TABLE "min"."tr_purch_detl"
                      ("purch_detl_ix" numeric(20,0) NOT NULL ,
                     "purch_ix" numeric(20,0) NOT NULL ,
                     "slno" numeric(7,0) NOT NULL ,
                     "currency_ix" numeric(20,0)  ,
                     "tc_cn" varchar(3)  ,
                     "tc_preffix" varchar(10)  ,
                     "tc_fr_no" varchar(20)  ,
                     "tc_to_no" varchar(20)  ,
                     "rt_basis" varchar(10)  ,
                     "ag_comm_rt" numeric(9,2)  ,
                     "ag_comm_amt" numeric(17,2)  ,
                     "cust_comm_rt" numeric(9,2)  ,
                     "cust_comm_amt" numeric(17,2)  ,
                     "tc_denomination" numeric(9,2)  ,
                     "tc_qnty" numeric(9,2)  ,
                     "examt" numeric(17,2)  ,
                     "exrate_purch" numeric(10,3)  ,
                     "examt_value" numeric(17,2)  ,
                     "sale_detl_ix" numeric(20,0)
              , PRIMARY KEY ("purch_detl_ix")
       , FOREIGN KEY "fk1_pd_sd_ix" ("sale_detl_ix"
       ) REFERENCES "min"."tr_sale_detl"
       ON DELETE  RESTRICT
       );
 
CREATE  INDEX "tc_from_no_purc"
        ON "min"."tr_purch_detl"
        ("tc_cn" ,
       "tc_preffix" );
 
CREATE  INDEX "tr_to_no_purc"
        ON "min"."tr_purch_detl"
        ("tc_preffix" ,
       "tc_to_no" );

CREATE TABLE "min"."tr_sale"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "sale_ix" numeric(20,0) NOT NULL ,
                     "co_ix" numeric(20,0)  ,
                     "sale_type" varchar(20)  ,
                     "docno" varchar(20) NOT NULL ,
                     "docdt" date  ,
                     "agent_ix" numeric(20,0)  ,
							"dealer_ix" numeric(18,0),                     "cust_ix" numeric(20,0)  ,
                     "cust_name" varchar(50)  ,
                     "cust_address" varchar(200)  ,
                     "cust_nationality" varchar(50)  ,
                     "cust_destination" varchar(100)  ,
                     "cust_tkt_no" varchar(50)  ,
                     "cust_journey_dt" date  ,
                     "cust_stay_prd" varchar(20)  ,
                     "pass_no" varchar(20)  ,
                     "pass_issu_dt" date  ,
                     "pass_issu_place" varchar(50)  ,
                     "pass_valid_upto" date  ,
                     "tot_examt_value" numeric(17,2)  ,
                     "ag_tot_comm_amt" numeric(17,2)  ,
                     "tot_amt" numeric(17,2)  ,
                     "cust_tot_comm_amt" numeric(17,2)  ,
                     "chq_details" varchar(200)  ,
                     "sale_exe_ix" numeric(20,0)  ,
                     "notes" varchar(500)  ,
                     "fa_ix" numeric(20,0)  ,
                     "pb_ix" numeric(20,0)  ,
                     "adj_ix" numeric(20,0)  ,
                     "spons_org" varchar(100)  ,
                     "acyear_ix" numeric(20,0) NOT NULL ,
                     "chq_no" varchar(20)
              , PRIMARY KEY ("sale_ix")
       , FOREIGN KEY "fk_12" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk1_sale_ix" ("sale_exe_ix"
       ) REFERENCES "min"."df_sale_exe"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "tr_sale UNIQUE (docno,acyear_ix)"
        ON "min"."tr_sale"
        ("docno" ,
       "acyear_ix" );


CREATE TABLE "min"."tr_sale_detl"
                      ("sale_detl_ix" numeric(20,0) NOT NULL ,
                     "sale_ix" numeric(20,0) NOT NULL ,
                     "slno" numeric(7,0) NOT NULL ,
                     "currency_ix" numeric(20,0)  ,
                     "tc_cn" varchar(3)  ,
                     "quota" varchar(5)  ,
                     "tc_preffix" varchar(10)  ,
                     "tc_fr_no" varchar(20)  ,
                     "tc_to_no" varchar(20)  ,
                     "tc_denomination" numeric(9,2)  ,
                     "tc_qnty" numeric(9,2)  ,
                     "rt_basis" varchar(10)  ,
                     "ag_comm_rt" numeric(9,2)  ,
                     "ag_comm_amt" numeric(17,2)  ,
                     "cust_comm_rt" numeric(9,2)  ,
                     "cust_comm_amt" numeric(17,2)  ,
                     "examt" numeric(17,2)  ,
                     "exrate_sale" numeric(10,3)  ,
                     "examt_value" numeric(17,2)  ,
                     "purch_detl_ix" numeric(20,0)
              , PRIMARY KEY ("sale_detl_ix")
       , FOREIGN KEY "fk1_sd_pd_ix" ("purch_detl_ix"
       ) REFERENCES "min"."tr_purch_detl"
       ON DELETE  RESTRICT
       );
 
CREATE  INDEX "tc_from_no_sale"
        ON "min"."tr_sale_detl"
        ("tc_preffix" ,
       "tc_fr_no" );
 
CREATE  INDEX "tc_to_no_sale"
        ON "min"."tr_sale_detl"
        ("tc_preffix" ,
       "tc_to_no" );