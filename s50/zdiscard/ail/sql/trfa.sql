CREATE TABLE "min"."tr_fa"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "fa_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(15)  ,
                     "fa_date" date NOT NULL ,
                     "narration" varchar(2000)  ,
                     "notes" varchar(500)  ,
                     "acyear_ix" numeric(18,0)
              , PRIMARY KEY ("fa_ix")
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "prime_book_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       );
 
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
                     "cost_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(5,0)
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cost_centre_ix" ("cost_ix"
       ) REFERENCES "min"."df_cost"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );

