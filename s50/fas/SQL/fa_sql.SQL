CREATE TABLE "min"."df_acsl_gr"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "acsl_gr_ix" numeric(20,0) NOT NULL ,
              "acsl_gr_cd" varchar(15)  ,
              "acsl_gr_title" varchar(50) NOT NULL ,
              "acsl_gr_type" char(10)  ,
              "print_pos" numeric(10,4)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("acsl_gr_ix"));
 
CREATE UNIQUE INDEX "acsl_gr_cd"
        ON "min"."df_acsl_gr"
        ("acsl_gr_cd" );
 
CREATE UNIQUE INDEX "acsl_gr_title"
        ON "min"."df_acsl_gr"
        ("acsl_gr_title" );
 
CREATE TABLE "min"."df_acsl_gr"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "acsl_gr_ix" numeric(20,0) NOT NULL ,
              "acsl_gr_cd" varchar(15)  ,
              "acsl_gr_title" varchar(50) NOT NULL ,
              "acsl_gr_type" char(10)  ,
              "print_pos" numeric(10,4)  ,
              "notes" varchar(500)
       , PRIMARY KEY ("acsl_gr_ix"));
 
CREATE UNIQUE INDEX "acsl_gr_cd"
        ON "min"."df_acsl_gr"
        ("acsl_gr_cd" );
 
CREATE UNIQUE INDEX "acsl_gr_title"
        ON "min"."df_acsl_gr"
        ("acsl_gr_title" );
 
CREATE TABLE "min"."df_acgroup_exp"
               ("acgroup_ix" numeric(20,0) NOT NULL ,
              "acgroup_title" varchar(50)  ,
              "level_no" numeric(4,0)  ,
              "print_pos" numeric(7,0)  ,
              "incl_remaining" char(1)  ,
              "root_acgroup_ix" numeric(20,0)  ,
              "level1_ix" numeric(20,0)  ,
              "level2_ix" numeric(20,0)  ,
              "level3_ix" numeric(20,0)  ,
              "level4_ix" numeric(20,0)  ,
              "level5_ix" numeric(20,0)
       , PRIMARY KEY ("acgroup_ix"));

CREATE TABLE "min"."df_acgroup"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "acgroup_ix" numeric(20,0) NOT NULL ,
              "acgroup_cd" char(15)  ,
              "acgroup_title" varchar(50) NOT NULL ,
              "par_acgroup_ix" numeric(20,0)  ,
              "root_acgroup_ix" numeric(20,0)  ,
              "print_pos" numeric(7,0)  ,
              "cum_title" varchar(500)  ,
              "notes" varchar(500)  ,
              "acgroup_type" varchar(50)  ,
              "incl_remaining" char(1)  ,
              "incl_remaining_key" varchar(50)
       , PRIMARY KEY ("acgroup_ix"));
 
CREATE UNIQUE INDEX "df_acgroup unique (incl_remaining_key)"
        ON "min"."df_acgroup"
        ("incl_remaining_key" );
 
CREATE TABLE "min"."df_acgr"
                      ("acgr_ix" numeric(20,0) NOT NULL ,
                     "slno" numeric(20,0)  ,
                     "root_acgroup_ix" numeric(20,0) NOT NULL ,
                     "acgroup_ix" numeric(20,0) NOT NULL ,
                     "ac_ix" numeric(20,0) NOT NULL ,
                     "notes" varchar(500)
              , PRIMARY KEY ("acgr_ix")
       , FOREIGN KEY "account_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "account_group_ix" ("acgroup_ix"
       ) REFERENCES "min"."df_acgroup"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_acgr unique ( ac_ix, root_acgroup_ix )"
        ON "min"."df_acgr"
        ("ac_ix" ,
       "root_acgroup_ix" );
 