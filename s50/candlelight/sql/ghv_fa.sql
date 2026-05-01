//
//----GRW FA………

alter table "min"."df_cost" add(
              "notes" varchar(500));

 
CREATE UNIQUE INDEX "df_cost unique (cost_cd)"
        ON "min"."df_cost"
        ("cost_cd" );
 
CREATE UNIQUE INDEX "df_cost unique (cost_title)"
        ON "min"."df_cost"
        ("cost_title" );

alter table "min"."df_pb" add("dir_entry" varchar(3));

  UPDATE "min"."df_pb"  
     SET "dir_entry" = 'N' 
where  "dir_entry"  is null ;
     


//drop table "min"."df_acsl_gr";

CREATE TABLE "min"."df_acsl_gr"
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
 
CREATE UNIQUE INDEX "acsl_gr_cd"
        ON "min"."df_acsl_gr"
        ("acsl_gr_cd" );
 
CREATE UNIQUE INDEX "acsl_gr_title"
        ON "min"."df_acsl_gr"
        ("acsl_gr_title" );

 grant all on "min"."df_acsl_gr" to min_user
;

CREATE TABLE "min"."df_acyear"
               ("acyear_ix" numeric(18,0) NOT NULL ,
              "short_yr" varchar(50) NOT NULL ,
              "long_yr" varchar(50)  ,
              "from_dt" date  ,
              "to_dt" date
       , PRIMARY KEY ("acyear_ix"));
 
CREATE UNIQUE INDEX "df_acyear unique (short_yr)"
        ON "min"."df_acyear"
        ("short_yr" );
 
grant all on "min"."df_acyear" to min_user
;

//--A/C HEAD INFO

Alter table "min"."df_ac" add(
"co_ix" numeric(18,0),
foreign key ("co_ix") references "min"."df_co" ("co_ix"))
;

Alter table "min"."df_ac" add(
"print_pos" numeric(8,4)  ,
"phone" varchar(50)  ,
"fax" varchar(50)  ,
"itax" varchar(50)  ,
"stax" varchar(200)  ,
"acsl_gr_ix" numeric(18,0)  ,
foreign key ("acsl_gr_ix") references "min"."df_acsl_gr" ("acsl_gr_ix")
)
;

alter table "min"."tr_fa" add("acyear_ix" numeric(18,0),
foreign key ("acyear_ix") references "min"."df_acyear" ("acyear_ix")
)
;

create table min.tmp_cash_flow
				(	session_id numeric(18,0) not null,
					co_ix numeric(18,0) not null,
					fa_ix numeric(18,0) not null,
					pb_ix numeric(18,0) not null,
					fa_date date,
					ac_ix numeric(18,0) not null,
					drcr char(1),
					amt numeric(18,2) ) ;

grant all on min.tmp_cash_flow to min_user ;

alter table min.tr_fa  modify site_ix null ;

update	min.df_ac
set		ac_type = 'L'
where    ac_type is null ;

commit ;