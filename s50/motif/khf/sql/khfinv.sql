//drop table min.df_transporter ;
//create table min.df_transporter
//(transporter varchar(100)
//, PRIMARY KEY (transporter));
//grant all on min.df_transporter to min_user ;

 
drop TABLE "min"."tr_inv" ;
CREATE TABLE "min"."tr_inv"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(15)  ,
                     "min_stat" varchar(15)  ,
                     "inv_ix" bigint NOT NULL ,
                     "co_ix" numeric(20,0) NOT NULL ,
                     "acyear_ix" numeric(20,0) NOT NULL ,
                     "inv_no" varchar(30) NOT NULL ,
                     "inv_dt" date NOT NULL ,
                     "co_no" varchar(30)  ,
                     "chal_ix" bigint  ,
                     "pb_ix" numeric(20,0)  ,
                     "fa_ix" numeric(20,0)  ,
                     "adj_ix" numeric(20,0)  ,
                     "chal_no" varchar(30)  ,
                     "chal_dt" date  ,
                     "lr_no" varchar(30)  ,
                     "lr_dt" date  ,
                     "case_fr_no" varchar(15)  ,
                     "case_to_no" varchar(15)  ,
                     "destination" varchar(100)  ,
                     "transporter" varchar(100)  ,
                     "consignee" varchar(100)  ,
                     "packed_in" varchar(30)  ,
                     "weight" varchar(30)  ,
                     "freight_to_pay" varchar(10)  ,
                     "freight_amt" numeric(14,2)  ,
                     "pty_ix" bigint NOT NULL ,
                     "gross_amt" numeric(12,2)  ,
                     "cd_allowed" varchar(10)  ,
                     "cd_amt" numeric(12,2)  ,
                     "spl_disc_amt" numeric(12,2)  ,
                     "cust_disc" numeric(12,2)  ,
                     "cust_disc_amt" numeric(12,2)  ,
                     "scheme_disc_amt" numeric(12,2)  ,
                     "st_ix" numeric(20,0)  ,
                     "st_rate" numeric(12,2)  ,
                     "st_amt" numeric(12,2)  ,
                     "st_sc_rate" numeric(12,2)  ,
                     "st_sc_amt" numeric(12,2)  ,
                     "ro_amt" numeric(12,2)  ,
                     "net_amt" numeric(12,2) NOT NULL ,
                     "narration" varchar(250)  ,
                     "rtlist_ix" bigint  ,
                     "pkg_chrg" numeric(12,2)  ,
                     "cust_ac_ix" numeric(20,0)  ,
                     "sale_ac_ix" numeric(20,0)  ,
                     "agent_ix" bigint  ,
                     "due_date" date  ,
                     "due_days" numeric(7,2)  ,
                     "adj_amt" numeric(12,2)  ,
                     "permit_no" varchar(20)  ,
                     "remarks" varchar(1000)  ,
                     "disc_ix" bigint  ,
                     "tot_asses_amt" numeric(14,2)  ,
                     "tot_excise_amt" numeric(14,2)  ,
                     "tot_net_sale_amt" numeric(14,2)  ,
                     "gatepass_no" varchar(20)  ,
                     "gatepass_dt" date  ,
                     "rsp_value" numeric(14,2)  ,
                     "excise_cess_amt" numeric(14,2)  ,
                     "tot_duty_paid" numeric(14,2)  ,
                     "heading_no" varchar(50),
							"excise_rate" numeric(10,2),
							"cash_disc_rt" numeric (10,2),
						   "cash_disc_amt" numeric (10,2)
              , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ac_ix" ("cust_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "sale_ac_ix" ("sale_ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "agent_ix" ("agent_ix"
       ) REFERENCES "min"."df_agent"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "disc_ix" ("disc_ix"
       ) REFERENCES "min"."df_disc"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
       , FOREIGN KEY "pty_ix" ("pty_ix"
       ) REFERENCES "min"."df_pty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "rtlist_ix" ("rtlist_ix"
       ) REFERENCES "min"."df_rtlist"
       ON DELETE  RESTRICT
       , FOREIGN KEY "st_ix" ("st_ix"
       ) REFERENCES "min"."df_st"
       ON DELETE  RESTRICT
       , FOREIGN KEY "chal_ix" ("chal_ix"
       ) REFERENCES "min"."tr_chal"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "inv_no"
        ON "min"."tr_inv"
        ("inv_no" ,
       "acyear_ix" );
 
CREATE  INDEX "inv_adj_ix"
        ON "min"."tr_inv"
        ("adj_ix" );

grant all on "min"."tr_inv" to min_user;


 
drop table "min"."tr_inv_detl" ;
create table "min"."tr_inv_detl"
         (
			"inv_detl_ix" 			bigint  ,
			"inv_ix" 				bigint NOT NULL ,
			"slno" 					numeric(5,0)  NOT NULL ,
			"item_ix" 				bigint NOT NULL ,			
			"qnty" 					numeric(10,2) NOT NULL ,			
			"rate" 					numeric(10,2) NOT NULL ,			
			"amt" 					numeric(12,2) NOT NULL ,
			"spl_disc_rate"   	numeric(10,2)  ,
			"spl_disc_amt" 		numeric(10,2)  ,
         "scheme_disc_rate"  	numeric (10,2),
         "scheme_disc_amt"  	numeric(10,2),
			"cd_rate"				numeric(15,10)  ,
			"cd_amt"					numeric(10,2)  
        , PRIMARY KEY ("inv_detl_ix")
    , FOREIGN KEY "item_ix" ("item_ix") REFERENCES "min"."df_item"
    , FOREIGN KEY "inv_ix" ("inv_ix") REFERENCES "min"."tr_inv"
   );

grant all on "min"."tr_inv_detl" to min_user;

