
drop table min.df_acgr	;	

CREATE TABLE "min"."df_acgr"
                      ("acgr_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(18,0)  ,
                     "root_acgroup_ix" numeric(18,0) NOT NULL ,
                     "acgroup_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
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
 
GRANT ALL ON min.df_acgr TO min_user ;

