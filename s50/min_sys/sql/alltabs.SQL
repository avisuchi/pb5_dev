CREATE TABLE "min"."df_site"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "timestamp" timestamp NOT NULL DEFAULT timestamp,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "site_ix" numeric(18,0) NOT NULL ,
              "site_cd" varchar(15)  ,
              "site_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("site_ix"));
 
grant select on min.df_site to min_user ;
 
CREATE TABLE "min"."df_ac"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "timestamp" timestamp NOT NULL DEFAULT timestamp,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ac_ix" numeric(18,0) NOT NULL ,
              "ac_cd" varchar(15)  ,
              "ac_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)  ,
              "ac_type" char(10)
       , PRIMARY KEY ("ac_ix"));
 
CREATE UNIQUE INDEX "ac_cd"
        ON "min"."df_ac"
        ("ac_cd" );
 

CREATE TABLE "min"."df_co"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "timestamp" timestamp NOT NULL DEFAULT timestamp,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "co_ix" numeric(18,0) NOT NULL ,
              "co_cd" varchar(15)  ,
              "co_title" varchar(50) NOT NULL ,
              "address" varchar(200)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("co_ix"));
 
CREATE TABLE "min"."df_pb"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "timestamp" timestamp NOT NULL DEFAULT timestamp,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "pb_ix" numeric(18,0) NOT NULL ,
              "pb_cd" varchar(15)  ,
              "pb_title" varchar(50) NOT NULL ,
              "pb_type" varchar(10) NOT NULL ,
              "ac_ix" numeric(18,0) NOT NULL ,
              "notes" varchar(500)
       , PRIMARY KEY ("pb_ix"));
 
CREATE TABLE "min"."tr_fa"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "timestamp" timestamp NOT NULL DEFAULT timestamp,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "fa_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "site_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(15)  ,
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
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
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
                     "adj_id" numeric(18,0)  ,
                     "orig_adj_id" numeric(18,0)  ,
                     "print_summary" varchar(10)  ,
                     "slno" numeric(18,0)
              , PRIMARY KEY ("fa_detl_ix")
       , FOREIGN KEY "account_head_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fa_master_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
       );
 
CREATE TABLE "minsys"."min_const"
             ("const_ix"   numeric(18,0),
              "const_user" varchar(50) NOT NULL ,
              "const_name" varchar(50) NOT NULL ,
              "const_value" varchar(50)  ,
              "const_default" varchar(50)  ,
              "const_remarks" varchar(100)
       , PRIMARY KEY ("const_ix"));
 
 
create table min.menu
( menu_ix        numeric(18,0) ,
  parent_menu_ix numeric(18,0) ,
  item		     varchar(50),
  description 	  varchar(50),
  window	        varchar(50),
  parm		     varchar(50),
  appl_id        varchar(50),
   primary key( menu_ix )
)

CREATE TABLE "minsys"."min_seq"
               ("seq_name" varchar(30) NOT NULL ,
              "seq_value" numeric(18,0) NOT NULL
       , PRIMARY KEY ("seq_name"));
 drop table min.df_fa_post ;

Create table min.df_fa_post      /* to define posting accounts for FA */
( fapost_ix  numeric(18,0) primary key,
  module_id  varchar(50),            /* Id strings are hard-code */
  post_id    varchar(50),            /* in applications */
  pb_ix      numeric(18,0) references min.df_pb( pb_ix ), 
                                     /* pb_ix will be defined in row
                                        where post_id is 'pb_ix' */
  ac_ix      numeric(18,0) references min.df_ac( ac_ix ),
                                     /* ac_ix will be defined in row
                                        where post_id is *not* 
                                                   null or '' */
  print_summary
             varchar(50),           /* to be copied to fa entry */
    constraint df_fa_post_U1 unique ( module_id, post_id )
)
;
grant select on min.df_fa_post to min_user ;

