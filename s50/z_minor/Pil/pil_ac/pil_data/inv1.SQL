CREATE TABLE "min"."tr_inv"
                      ("min_uid" varchar(50)  DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "inv_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "inv_no" varchar(50) NOT NULL ,
                     "inv_dt" date NOT NULL ,
                     "chal_no" varchar(50)  ,
                     "chal_dt" date  ,
                     "ord_no" varchar(50)  ,
                     "ord_dt" date  ,
                     "station" varchar(50)  ,
                     "lr_rr_no" varchar(50)  ,
                     "lr_rr_dt" date  ,
                     "transpoter" varchar(50)  ,
                     "freight" numeric(16,2)  ,
                     "weight" numeric(8,2)  ,
                     "qnty" numeric(10,0)  ,
                     "party_bank" varchar(50)  ,
                     "remarks" varchar(50)  ,
                     "item_tot" numeric(8,2)  ,
                     "item_value" numeric(10,2)  ,
                     "net_amt" numeric(10,2)  ,
                     "narration_1" varchar(50)  ,
                     "narration_2" varchar(50)  ,
                     "narration_3" varchar(50)  ,
                     "narr_1_amt" numeric(8,2)  ,
                     "narr_2_amt" numeric(8,2)  ,
                     "narr_3_amt" numeric(8,2)  ,
                     "adj_amt" numeric(8,2)  ,
                     "adv_rec" numeric(8,2)  ,
                     "pb_ix" numeric(18,0)  ,
                     "fa_ix" numeric(18,0)  ,
                     "adj_id" numeric(18,0)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "df_ac" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       );
 
