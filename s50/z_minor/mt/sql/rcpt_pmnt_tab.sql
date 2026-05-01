drop TABLE "min"."df_instrument"
drop table "min"."tr_rcpt_detl";
drop table "min"."tr_rcpt_chq_detl";
drop table "min"."tr_rcpt";

drop table "min"."tr_pymt_detl";
drop table "min"."tr_pymt_chq_detl";
drop table "min"."tr_pymt";

CREATE TABLE "min"."df_instrument"
                      ( "min_uid" varchar(50) NOT NULL DEFAULT current user,
                     	"min_mid" varchar(50)  ,
                     	"min_stat" varchar(50)  ,
								"instrument_ix" numeric(18,0) NOT NULL ,
                     	"instrument_cd" varchar(15)  NOT NULL ,
                     	"instrument_title" varchar(50) NOT NULL,
								"is_unique" varchar(10) 
 							, PRIMARY KEY ("instrument_ix")
				);

grant all on "min"."df_instrument" to min_user;

CREATE TABLE "min"."tr_rcpt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "rcpt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
							"rcpt_no" varchar(15),
                     "rcpt_dt" date NOT NULL ,
                     "cust_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)	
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
		     				"instrument_ix" numeric(18,0) NOT NULL,	
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt"
       ON DELETE  RESTRICT
		, FOREIGN KEY "instrument_ix" ("instrument_ix"
       ) REFERENCES "min"."df_instrument"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_rcpt_chq_detl" to min_user;

CREATE TABLE "min"."tr_pymt"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "fa_ix" numeric(18,0)  ,
                     "pb_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0) NOT NULL ,
	                  "pymt_no" varchar(15),
                     "pymt_dt" date NOT NULL ,
                     "supp_ix" numeric(18,0) NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
		     "perticular" varchar(250)		     	  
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
								"rcpt_chq_detl_ix" numeric(18,0),
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "chq_slno" numeric(5,0) NOT NULL ,
                     "chq_no" varchar(50)  ,
                     "chq_dt" date  , 
							"drawee_bank" varchar(50)  ,                    
		     				"instrument_ix" numeric(18,0) not null,	
                     "amt" numeric(13,2) NOT NULL
              , PRIMARY KEY ("chq_detl_ix")
       , FOREIGN KEY "pymt_ix" ("pymt_ix"
       ) REFERENCES "min"."tr_pymt"
       ON DELETE  RESTRICT
		 , FOREIGN KEY "rcpt_chq_detl_ix" ("rcpt_chq_detl_ix"
       ) REFERENCES "min"."tr_rcpt_chq_detl"
       ON DELETE  RESTRICT
		 , FOREIGN KEY "instrument_ix" ("instrument_ix"
       ) REFERENCES "min"."df_instrument"
       ON DELETE  RESTRICT
       );

grant all on  "min"."tr_pymt_chq_detl" to min_user;


