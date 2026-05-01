//payment entry
drop table "min"."tr_pymt" ;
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
                     "supp_ix" bigint NOT NULL ,                     
                     "amt" numeric(13,2) NOT NULL ,
                     "bankac_ix" numeric(18,0) NOT NULL ,
							"dradj_amt" numeric(13,2),
		     				"perticular" varchar(250)	,
		    			   "chq_no"	  varchar(15),	
                     "pymt_no" varchar(15),
							"pymt_amt" numeric(13,2) 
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
       ,  FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       , FOREIGN KEY "supp_ix" ("supp_ix"
       ) REFERENCES "min"."df_pty"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_pymt" to min_user;

CREATE UNIQUE INDEX "pymt_no"
        ON "min"."tr_pymt"
        ("pymt_no","acyear_ix" ); 
drop table "min"."tr_pymt_detl" ;
 
CREATE TABLE "min"."tr_pymt_detl"
                      ("pymt_detl_ix" numeric(18,0) NOT NULL ,
                     "pymt_ix" numeric(18,0) NOT NULL ,
                     "pymt_slno" numeric(5,0) NOT NULL ,
							 "chq_slno" numeric(5,0) NOT NULL ,
                     "aradj_ix" numeric(18,0)  ,
							"dradj_ix" numeric(18,0),     
                     "adj_amt" numeric(13,2) NOT NULL 
              , PRIMARY KEY ("pymt_detl_ix")
       , FOREIGN KEY "pymt_ix" ("pymt_ix"
       ) REFERENCES "min"."tr_pymt"
       ON DELETE  RESTRICT
       );
 
grant all on  "min"."tr_pymt_detl" to min_user;


drop table "min"."tr_pymt_chq_detl" ;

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



