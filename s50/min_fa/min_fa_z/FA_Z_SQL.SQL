drop table "min"."tr_fa_detl_z";
drop table "min"."tr_fa_z";
drop table "min"."df_pb_z";
drop table "min"."df_fa_post_z";
drop table "min"."df_cost_z";
drop table "min"."df_ac_z";
drop table "min"."df_acsl_gr_z";
drop table "min"."df_co_z";


CREATE TABLE "min"."df_co_z"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "co_ix" numeric(18,0) NOT NULL ,
              "co_cd" varchar(15) NOT NULL ,
              "co_title" varchar(50) NOT NULL ,
              "itax" varchar(50)  ,
              "stax" varchar(50)  ,
              "address" varchar(200)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("co_ix"));
 
CREATE UNIQUE INDEX "df_co_z unique (co_cd)"
        ON "min"."df_co_z"
        ("co_cd" );

grant all on "min"."df_co_z" to min_user;


CREATE TABLE "min"."df_acsl_gr_z"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "acsl_gr_ix" numeric(18,0) NOT NULL ,
              "acsl_gr_cd" varchar(15)  ,
              "acsl_gr_title" varchar(50) NOT NULL ,
              "acsl_gr_type" char(10)  ,
              "print_pos" numeric(8,4)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("acsl_gr_ix"));
 
CREATE UNIQUE INDEX "acsl_gr_cd_z"
        ON "min"."df_acsl_gr_z"
        ("acsl_gr_cd" );
 
CREATE UNIQUE INDEX "acsl_gr_title_z"
        ON "min"."df_acsl_gr_z"
        ("acsl_gr_title" );

grant all on "min"."df_acsl_gr_z" to min_user;

CREATE TABLE "min"."df_ac_z"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "ac_cd" varchar(15)  ,
                     "ac_title" varchar(50) NOT NULL ,
                     "address" varchar(200)  ,
                     "phone" varchar(50)  ,
                     "fax" varchar(50)  ,
                     "itax" varchar(50)  ,
                     "stax" varchar(200)  ,
                     "ac_type" char(10)  ,
                     "acsl_gr_ix" numeric(18,0)  ,
                     "co_ix" numeric(18,0)  ,
                     "print_pos" numeric(8,4)  ,
                     "notes" varchar(500)  
              , PRIMARY KEY ("ac_ix")
       , FOREIGN KEY "acsl_group_ix" ("acsl_gr_ix"
       ) REFERENCES "min"."df_acsl_gr_z"
       ON DELETE  RESTRICT
       , FOREIGN KEY "company_ix" ("co_ix"
       ) REFERENCES "min"."df_co_z"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "ac_cd_z"
        ON "min"."df_ac_z"
        ("ac_cd" );
 
CREATE UNIQUE INDEX "ac_title_z"
        ON "min"."df_ac_z"
        ("ac_title" ); 

grant all on "min"."df_ac_z" to min_user;

 
CREATE TABLE "min"."df_cost_z"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "cost_ix" numeric(18,0) NOT NULL ,
              "cost_cd" varchar(15)  ,
              "cost_title" varchar(50) NOT NULL ,
              "cost_type" varchar(10)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("cost_ix"));
 
CREATE UNIQUE INDEX "df_cost_z unique (cost_cd)"
        ON "min"."df_cost_z"
        ("cost_cd" );
 
CREATE UNIQUE INDEX "df_cost_z1 unique (cost_title)"
        ON "min"."df_cost_z"
        ("cost_title" );

grant all on "min"."df_cost_z" to min_user;

CREATE TABLE "min"."df_pb_z"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "pb_ix" numeric(18,0) NOT NULL ,
              "pb_cd" varchar(15)  ,
              "pb_title" varchar(50) NOT NULL ,
              "pb_type" varchar(10)  ,
              "ac_ix" numeric(18,0)  ,
              "dir_entry" varchar(3)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("pb_ix"));
 
CREATE UNIQUE INDEX "df_pb_z unique (pb_cd)"
        ON "min"."df_pb_z"
        ("pb_cd" );
 
CREATE UNIQUE INDEX "df_pb_z unique (pb_title)"
        ON "min"."df_pb_z"
        ("pb_title" );

grant all on "min"."df_pb_z" to min_user;
 

 
CREATE TABLE "min"."df_fa_post_z"
                      ("fapost_ix" numeric(18,0) NOT NULL ,
                     "module_id" varchar(50) NOT NULL ,
                     "post_id" varchar(50) NOT NULL ,
                     "pb_ix" numeric(18,0)  ,
                     "ac_ix" numeric(18,0)  ,
                     "print_summary" varchar(50)
              , PRIMARY KEY ("fapost_ix")
       , FOREIGN KEY "df_ac" ("ac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT
       , FOREIGN KEY "df_pb" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_fa_post_z unique (module_id,post_id)"
        ON "min"."df_fa_post_z"
        ("module_id" ,
       "post_id" );

grant all on "min"."df_fa_post_z" to min_user;
 

 

 

 
CREATE TABLE "min"."tr_fa_z"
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
       ) REFERENCES "min"."df_co_z"
       ON DELETE  RESTRICT
       , FOREIGN KEY "prime_book_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_fa_z" to min_user;
 

 
CREATE TABLE "min"."tr_fa_detl_z"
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
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT
       , FOREIGN KEY "cost_centre_ix" ("cost_ix"
       ) REFERENCES "min"."df_cost_z"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT
       );
 
grant all on "min"."tr_fa_detl_z" to min_user;

