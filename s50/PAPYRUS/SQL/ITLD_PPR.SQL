drop table "min"."ti_itld";

CREATE TABLE "min"."ti_itld"
                    ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "itld_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0)  ,
                     "itld_dt" date NOT NULL ,
                     "item_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(50)  ,
                     "ref_ix" numeric(18,0)  ,
                     "qnty" numeric(18,4) NOT NULL ,
							"no_of_bales" numeric(18,4) ,
							"no_of_reams" numeric(18,4) ,
                     "rate" numeric(20,2) NOT NULL ,
                     "value" numeric(20,2) NOT NULL , 
                     "narration" varchar(500)  ,
		     				"godown_ix" numeric(18,0) ,
							"site_ix" numeric(18,0) 
              , PRIMARY KEY ("itld_ix")
       , FOREIGN KEY "co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "item" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       );

GRANT ALL ON min.ti_itld TO min_user ;