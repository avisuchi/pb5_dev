CREATE TABLE "min"."df_ac"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
              	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
              	"ac_ix" numeric(18,0) NOT NULL ,
              	"ac_cd" varchar(15)  ,
              	"ac_title" varchar(50) NOT NULL ,
             	"address" varchar(200)  ,
              	"notes" varchar(500)  ,
		"cost_cent_cd" varchar(15),
		"print_ord" varchar(15),
             	"ac_type" char(10),
       		 PRIMARY KEY ("ac_ix"));
 
CREATE UNIQUE INDEX "ac_cd"
        ON "min"."df_ac"
        ("ac_cd" );

grant all on "min"."df_ac" to min_user;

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


 

//Account Year

CREATE TABLE "min"."df_acyear"
               (
		"acyear_ix" numeric(18,0) NOT NULL ,              
              	"short_yr" varchar(50)  ,
              	"long_yr" varchar(50)  ,
              	"from_dt" date,
		"to_dt"   date,
		"acyr_closed_yn" varchar(10)
       	, PRIMARY KEY ("acyear_ix")
	, unique (short_yr));
 
grant all on "min"."df_acyear" to min_user;
 
 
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