// //  SQL's For MINF2C1.PBL  // //


//Costing Info.

drop table	min.df_cost	;

create table min.df_cost
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cost_ix       		numeric(18,0)	not null								,
	cost_cd       		varchar(15) 											,
	cost_title			varchar(50)		not null								,
	cost_type			varchar(10)												,
	notes					varchar(500) 											,
	primary key (cost_ix)
);

grant all on min.df_cost to min_user ;


//A/c Sub. Ledger Group Head Info.

drop table	min.df_acsl_gr	;

create table min.df_acsl_gr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	acsl_gr_ix			numeric(18,0)	not null								,
	acsl_gr_cd			varchar(15)												,
	acsl_gr_title		varchar(50)		not null								,
	acsl_gr_type		char(10)                      					,
	print_pos			numeric(8,4)											,
	ac_categ_ix			numeric(18,0)  										,
	notes					varchar(500)                  					,
	primary key (acsl_gr_ix)
);

grant all on min.df_acsl_gr to min_user ;

create unique index acsl_gr_cd 
	on min.df_acsl_gr (acsl_gr_cd asc)	;

create unique index acsl_gr_title 
	on min.df_acsl_gr (acsl_gr_title asc)	;


//Account Head Info.

drop table	min.df_ac	;

create table min.df_ac
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	ac_ix					numeric(18,0)	not null								,
	"ac_cd" 			varchar(15) NULL,
	"ac_title"      		varchar(50) NOT NULL,
	"address"       		varchar(200) NULL,
	"phone" 			varchar(50) NULL,
	"fax"   			varchar(50) NULL,
	"itax"  			varchar(50) NULL,
	"stax"  			varchar(200) NULL,
	"ac_type"       		char(10) NULL,
	"acsl_gr_ix"    		numeric(18,0) NULL,
	"co_ix" 			numeric(18,0) NULL,
	"print_pos"     		numeric(8,4) NULL,
	"notes" 			varchar(500) NULL,	
	primary key (ac_ix)															,
	foreign key acsl_gr_ix (acsl_gr_ix)	references min.df_acsl_gr (acsl_gr_ix)	
);

grant all on min.df_ac to min_user ;


//Prime Book Info.

drop table	min.df_pb	;

create table min.df_pb
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"pb_cd" 			varchar(15) NULL,
	"pb_title"      		varchar(50) NOT NULL,
	"pb_type"       		varchar(10) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"dir_entry"     		varchar(3) NULL,
	"notes" 			varchar(500) NULL,
	primary key (pb_ix)
);

grant all on min.df_pb to min_user ;













drop table "min"."df_fa_post"	;

CREATE TABLE "min"."df_fa_post"
(
	"fapost_ix"     		numeric(18,0) NOT NULL,
	"module_id"     		varchar(50) NOT NULL,
	"post_id"       		varchar(50) NOT NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"print_summary" 		varchar(50) NULL,
	"remarks"       		varchar(50) NULL,
	PRIMARY KEY ("fapost_ix")
);


drop table "min"."tr_fa"	;

CREATE TABLE "min"."tr_fa"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"fa_ix" 			numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"ref_no"        		varchar(15) NULL,
	"fa_date"       		date NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"acyear_ix"     		numeric(18,0) NULL,
	PRIMARY KEY ("fa_ix")
);


drop table "min"."tr_fa_detl"	;

CREATE TABLE "min"."tr_fa_detl"
(
	"fa_ix" 			numeric(18,0) NOT NULL,
	"fa_detl_ix"    		numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"drcr"  			char(1) NOT NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"cq_no" 			varchar(20) NULL,
	"cq_clg_dt"     		date NULL,
	"cost_ix"       		numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	PRIMARY KEY ("fa_detl_ix")
);


drop table "min"."df_acgr"	;

CREATE TABLE "min"."df_acgr"
(
	"acgr_ix"       		numeric(18,0) NOT NULL,
	"print_pos"     		numeric(4,0) NULL,
	"acgr_title"    		varchar(50) NULL,
	"acgr_type"     		varchar(50) NULL,
	"par_acgr_ix"   		numeric(18,0) NULL,
	"root_acgr_ix"  		numeric(18,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"subleg_flg"    		varchar(5) NULL,
	"all_ac_reqd"   		varchar(5) NULL,
	PRIMARY KEY ("acgr_ix")
);



//-------------------------------------------------
//--   Add foreign key definitions
//-------------------------------------------------


CREATE UNIQUE INDEX "acsl_gr_cd" ON "min"."df_acsl_gr"
(
	"acsl_gr_cd" ASC
);

CREATE UNIQUE INDEX "acsl_gr_title" ON "min"."df_acsl_gr"
(
	"acsl_gr_title" ASC
);

CREATE UNIQUE INDEX "df_cost unique (cost_cd)" ON "min"."df_cost"
(
	"cost_cd" ASC
);

CREATE UNIQUE INDEX "df_cost unique (cost_title)" ON "min"."df_cost"
(
	"cost_title" ASC
);

ALTER TABLE "min"."df_ac"
	ADD FOREIGN KEY "acsl_group_ix" ("acsl_gr_ix") 
	REFERENCES "min"."df_acsl_gr" ("acsl_gr_ix")
;

ALTER TABLE "min"."df_ac"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

CREATE UNIQUE INDEX "ac_cd" ON "min"."df_ac"
(
	"ac_cd" ASC
);

CREATE UNIQUE INDEX "ac_title" ON "min"."df_ac"
(
	"ac_title" ASC
);

CREATE UNIQUE INDEX "df_pb unique (pb_cd)" ON "min"."df_pb"
(
	"pb_cd" ASC
);

CREATE UNIQUE INDEX "df_pb unique (pb_title)" ON "min"."df_pb"
(
	"pb_title" ASC
);

ALTER TABLE "min"."df_fa_post"
	ADD FOREIGN KEY "df_ac" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."df_fa_post"
	ADD FOREIGN KEY "df_pb" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
;

CREATE UNIQUE INDEX "df_fa_post unique (module_id,post_id)" ON "min"."df_fa_post"
(
	"module_id" ASC,
	"post_id" ASC
);

ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "company_ix" ("co_ix") 
	REFERENCES "min"."df_co" ("co_ix")
;

ALTER TABLE "min"."tr_fa"
	ADD FOREIGN KEY "prime_book_ix" ("pb_ix") 
	REFERENCES "min"."df_pb" ("pb_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "account_head_ix" ("ac_ix") 
	REFERENCES "min"."df_ac" ("ac_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "cost_centre_ix" ("cost_ix") 
	REFERENCES "min"."df_cost" ("cost_ix")
;

ALTER TABLE "min"."tr_fa_detl"
	ADD FOREIGN KEY "fa_master_ix" ("fa_ix") 
	REFERENCES "min"."tr_fa" ("fa_ix")
;


//Grant

grant all on "min"."df_acsl_gr" to min_user ;

grant all on "min"."df_cost" to min_user ;

grant all on "min"."df_ac" to min_user ; 

grant all on "min"."df_pb" to min_user ;

grant all on "min"."df_fa_post" to min_user ;

grant all on "min"."tr_fa" to min_user ;

grant all on "min"."tr_fa_detl" to min_user ;

grant all on "min"."df_acgr" to min_user ;





CREATE TABLE "min"."df_ac_list"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "ac_list_ix" numeric(18,0) NOT NULL ,
              "list_name" varchar(50) NOT NULL ,
              "ac_ix" numeric(18,0) NOT NULL ,
              "notes" varchar(500)
       , PRIMARY KEY ("ac_list_ix"));
 
CREATE UNIQUE INDEX "list_ac"
        ON "min"."df_ac_list"
        ("list_name" ,
       "ac_ix" );
 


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
 