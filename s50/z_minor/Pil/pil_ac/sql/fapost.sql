CREATE TABLE "min"."df_fa_post"
                      ("fapost_ix" numeric(18,0) NOT NULL ,
                     "module_id" varchar(50) NOT NULL ,
                     "post_id" varchar(50) NOT NULL ,
                     "pb_ix" numeric(18,0)  ,
                     "ac_ix" numeric(18,0)  ,
                     "print_summary" varchar(50)  ,
                     "remarks" varchar(50)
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
 
