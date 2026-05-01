//drop table "minsys"."min_const";

CREATE TABLE "minsys"."min_const"
                      ("const_ix" numeric(18,0) NOT NULL ,
                     "const_user" varchar(50) NOT NULL ,
                     "const_name" varchar(50) NOT NULL ,
                     "const_value" varchar(50)  ,
                     "const_default" varchar(50)  ,
                     "const_remarks" varchar(100)  ,
                     "co_ix" numeric(18,0)
              , PRIMARY KEY ("const_ix")
       , FOREIGN KEY "df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       );
grant all on "minsys"."min_const" to min_user;