drop table "min"."tr_indent" ;
CREATE TABLE  "min"."tr_indent"
    (	"min_uid" varchar(50)     NOT NULL DEFAULT current user,
		"min_mid" varchar(50)   ,
		"min_stat" varchar(50)  ,
		"indent_ix" numeric(18,0)    NOT NULL ,
		"co_ix"	numeric(18,0)       NOT null,		
		"acyear_ix" numeric(18,0)    NOT null,
		"indent_no"    varchar(15),
     	"indent_dt"	date,
		"cust_ix"  numeric(18,0) ,
		"dely_prd" varchar(100),	              	
		"particulars" varchar(250),
		"consignee"  varchar(100),
		"mode_of_trns" varchar(100),
		"lr_details"  varchar(100),
        PRIMARY KEY ("indent_ix")
	, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "cust_ix" ("cust_ix")
       	 REFERENCES "min"."df_ac"
      	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_indent" to min_user;

CREATE UNIQUE INDEX "indent_no"
        ON "min"."tr_indent"
        ("indent_no","acyear_ix" );

drop table "min"."tr_indent_detl" ;

CREATE TABLE "min"."tr_indent_detl"
                      ( "indent_detl_ix" numeric(18,0) NOT NULL ,
               			"indent_ix" numeric(18,0)      NOT NULL ,
                     	"slno" numeric(5,0)            NOT NULL ,
                     	"qlty_ix" numeric(18,0)        NOT NULL ,
	                   	"qnty" numeric(12,2),
              		    	"particulars" varchar(250) ,
                        "comp_yn"   char(1)
                    	, PRIMARY KEY ("indent_detl_ix")
       , FOREIGN KEY "qlty_ix" ("qlty_ix"
       ) REFERENCES "min"."df_qlty"
       ON DELETE  RESTRICT
       , FOREIGN KEY "indent_ix" ("indent_ix"
       ) REFERENCES "min"."tr_indent"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_indent_detl" to min_user; 


alter table "min"."tr_chal_inv_detl" add FOREIGN KEY "indent_detl_ix" ( "indent_detl_ix") REFERENCES "min"."tr_indent_detl" ON DELETE  RESTRICT ;

alter table min.tr_chal_inv_detl add( "size1" numeric(6,2) ,
                                      "size2" numeric(6,2) ) ;

update  min.tr_chal_inv_detl i, min.df_qlty q
   set i.size1 = q.size1, i.size2 = q.size2
 WHERE ( i.qlty_ix = q.qlty_ix )   ;
commit ;
