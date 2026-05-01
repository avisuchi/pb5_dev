//CREATE TABLE "min"."df_item"
//             ("min_uid" 	varchar(50) NOT NULL DEFAULT current user,
//              "min_mid" 	varchar(50)  ,
//              "min_stat" 	varchar(50)  ,
//              "item_ix" 	numeric(18,0) NOT NULL ,
//              "item_cd"	 	varchar(15)  ,
//              "item_title" varchar(50) NOT NULL ,
//              "item_uom" 	varchar(10)  ,
//              "item_type" 	varchar(10)  , 
//	      	  "min_qnty" 	numeric(18,4)  ,
//              "max_qnty" 	numeric(18,4)  ,
//              "rol_qnty" 	numeric(18,4)  ,
//              "ord_qnty" 	numeric(18,4)  ,             
//              "notes" 		varchar(500),
//				  "excise_rate" numeric(7,2),
//				  "cess_rate"	 numeric(7,2)		              
//       , PRIMARY KEY ("item_ix"));
//
//
//GRANT ALL ON min.df_item TO min_user ;

//drop table min.tr_bill_pass_detl;
//drop table min.tr_bill_pass;
//drop table min.tr_issue_detl;
//drop table min.tr_issue;
//drop table min.tr_rcpt_detl;
//drop table min.tr_rcpt;
//drop table min.tr_indent_detl;
//drop table min.tr_indent;
//drop table min.df_supp;

drop table min.ti_itld;

CREATE TABLE "min"."df_supp"
         ( "min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"supp_ix" 		numeric(18,0) NOT NULL ,			
			"supp_cd" 		varchar(15)  ,			
         "supp_title" 	varchar(50) NOT NULL ,			
			"address" varchar(250)  ,
         PRIMARY KEY ("supp_ix"),
       		  ); 

grant all on "min"."df_supp" to min_user;

CREATE TABLE "min"."ti_itld"
                    ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "itld_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL ,
                     "pb_ix" numeric(18,0)  ,
                     "itld_dt" date NOT NULL ,
                     "item_ix" numeric(18,0) NOT NULL ,
                     "ref_no" varchar(50)  ,
                     "ref_ix" numeric(18,0)  ,
                     "qnty" numeric(20,4) NOT NULL ,
                     "rate" numeric(20,2) NOT NULL ,
                     "value" numeric(20,2) NOT NULL , 
                     "narration" varchar(500)  ,
		     				"godown_ix" numeric(18,0) ,
							"site_ix"  numeric(18,0) ,
							"section_ix" numeric(18,0) ,
							"cost_ix"	 numeric(18,0)  
              , PRIMARY KEY ("itld_ix")
       , FOREIGN KEY "co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "item" ("item_ix"
       ) REFERENCES "min"."df_item"
       ON DELETE  RESTRICT
		 , FOREIGN KEY "section_ix" ("section_ix"
       ) REFERENCES "min"."df_section"
       ON DELETE  RESTRICT
		 , FOREIGN KEY "cost_ix" ("cost_ix"
       ) REFERENCES "min"."df_cost"
       ON DELETE  RESTRICT
       );

GRANT ALL ON min.ti_itld TO min_user ;

//indent 

CREATE TABLE  "min"."tr_indent"
      (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(50)  ,
		"min_stat" 	varchar(50)  ,
		"indent_ix" numeric(18,0) NOT NULL ,
		"co_ix"		numeric(18,0) not null,		
		"acyear_ix" numeric(18,0) not null,
		"indent_no" varchar(15),
		"indent_dt"	date,		
		"supp_ix"  	numeric(18,0) ,		              	
		"particulars" varchar(250),		
        PRIMARY KEY ("indent_ix")
	, FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "supp_ix" ("supp_ix")
       	 REFERENCES "min"."df_supp"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_indent" to min_user;

CREATE TABLE "min"."tr_indent_detl"
				( "indent_detl_ix" numeric(18,0) NOT NULL ,
				"indent_ix" numeric(18,0) NOT NULL ,
				"slno" numeric(5,0) NOT NULL ,
				"item_ix" numeric(18,0) NOT NULL ,
				"qnty" numeric(12,2),
				"completed"   varchar(10),
				"req_dt"			date,
				"particulars" varchar(250) 
				, PRIMARY KEY ("indent_detl_ix")
				, FOREIGN KEY "item_ix" ("item_ix"
				) REFERENCES "min"."df_item"
				ON DELETE  RESTRICT
				, FOREIGN KEY "indent_ix" ("indent_ix"
				) REFERENCES "min"."tr_indent"
				ON DELETE  RESTRICT
				);
grant all on "min"."tr_indent_detl" to min_user;

create table	min.tr_rcpt		
(	
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)												,
	min_stat			varchar(50) 											,
	rcpt_ix			numeric(18,0)	not null								,
	docno				varchar(15)												,
	docdt				date				not null								,
	co_ix				numeric(18,0)											,
	supp_ix			numeric(18,0)											,
	godown_ix		numeric(18,0)											,
	acyear_ix 		numeric(18,0) not null								,
	value				numeric(12,2)											,
	other_adj		numeric(12,2)											,
	excise_amt		numeric(12,2)											,
	adj_type			varchar(10)												,
	adj_ix			numeric(18,0)											,
	pb_ix	  			numeric(18,0)											,
	fa_ix  			numeric(18,0)											,
	net_value		numeric(12,2)											,
	narration		varchar(200)											,
	primary key		(rcpt_ix)
	,foreign key co_ix (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict
	,foreign key godown_ix (godown_ix)	
		references min.df_godown (godown_ix)			
			on delete restrict
	,foreign key supp_ix (supp_ix)	
		references min.df_supp (supp_ix)			
			on delete restrict
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT		
	,FOREIGN KEY "pb_ix" ("pb_ix")
       	 REFERENCES "min"."df_pb"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "fa_ix" ("fa_ix")
       	 REFERENCES "min"."tr_fa"
       	ON DELETE  RESTRICT);

grant all on min.tr_rcpt to min_user ;


create table	min.tr_rcpt_detl		
(	
	rcpt_detl_ix	numeric(18,0)	not null								,
	rcpt_ix			numeric(18,0)	not null								,
	indent_detl_ix	numeric(18,0)											,
	slno				numeric(5,0)											,
	item_ix 			numeric(18,0)	not null								,
	qnty 				numeric(12,4)	not null								,
	rate				numeric(12,4)											,
	value				numeric(12,4)											,
	narration		varchar(100)											,
	itld_ix			numeric(18,0)											,	
	primary key		(rcpt_detl_ix)
	,foreign key rcpt_ix (rcpt_ix)	
		references min.tr_rcpt (rcpt_ix)			
			on delete restrict
	,foreign key item_ix (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict
	,foreign key indent_detl_ix (indent_detl_ix)	
		references min.tr_indent_detl (indent_detl_ix)			
			on delete restrict
	
);

grant all on min.tr_rcpt_detl to min_user ;


create table	min.tr_issue	
(	
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)												,
	min_stat			varchar(50)												,
	issue_ix			numeric(18,0)	not null								,
	docno				varchar(15)												,
	docdt				date				not null								,
	taken_by			varchar(50)												,
	co_ix				numeric(18,0) 											,
	cust_ix			numeric(18,0)  										,
	godown_ix		numeric(18,0)											,
	acyear_ix		numeric(18,0)											,
	value				numeric(12,2) 											,
	narration		varchar(200)											,
	primary key		(issue_ix)
	,foreign key co_ix (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict
	,foreign key godown_ix (godown_ix)	
		references min.df_godown (godown_ix)			
			on delete restrict
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "cust_ix" ("cust_ix")
       	 REFERENCES "min"."df_cust"
       	ON DELETE  RESTRICT
);

grant all on min.tr_issue to min_user ;

create table	min.tr_issue_detl
(	
	issue_detl_ix	numeric(18,0)	not null								,
	issue_ix			numeric(18,0)	not null								,
	slno				numeric(5,0)											,
	item_ix			numeric(18,0)											,
	qnty				numeric(12,4) 											,
	rate				numeric(12,4)											,
	value				numeric(12,4)											,
	narration		varchar(10)												,
	itld_ix			numeric(18,0) 											,
	section_ix		numeric(18,0) 											,
	cost_ix			numeric(18,0) 											,
	primary key		(issue_detl_ix)
	,foreign key issue_ix (issue_ix)	
		references min.tr_issue (issue_ix)			
			on delete restrict
	,foreign key item_ix (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict
	,foreign key section_ix (section_ix)	
		references min.df_section (section_ix)			
			on delete restrict
	,foreign key cost_ix (cost_ix)	
		references min.df_cost (cost_ix)			
			on delete restrict			
);

grant all on min.tr_issue_detl to min_user ;

CREATE TABLE "min"."tr_bill_pass"
          (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"bill_ix"		numeric(18,0) NOT NULL ,
			"co_ix" 				numeric(18,0) not null,			
			"supp_ix" 			numeric(18,0),
			"acyear_ix" 		numeric(18,0) not null,			
         "ref_no" 			varchar(30)  ,
         "docdt" 				date NOT NULL ,			
			"pb_ix"	  			numeric(18,0),
			"fa_ix"   			numeric(18,0),
			"purc_ac_ix"		numeric(18,0),			
			"amt"					numeric(12,2),			
			"narration" 		varchar(250)
         , PRIMARY KEY ("bill_ix")
       , FOREIGN KEY "supp_ix" ("supp_ix"
       ) REFERENCES "min"."df_supp"
       ON DELETE  RESTRICT
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT	
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "pb_ix" ("pb_ix")
       	 REFERENCES "min"."df_pb"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "purc_ac_ix" ("ac_ix")
       	 REFERENCES "min"."df_ac"
       	ON DELETE  RESTRICT
	,FOREIGN KEY "fa_ix" ("fa_ix")
       	 REFERENCES "min"."tr_fa"
       	ON DELETE  RESTRICT);
 
grant all on "min"."tr_bill_pass" to min_user;
 
CREATE TABLE "min"."tr_bill_pass_detl"
                      (
			"bill_detl_ix" 	numeric(18,0) NOT NULL ,
			"bill_ix" 		numeric(18,0) NOT NULL ,
			"rcpt_ix" 		numeric(18,0) NOT NULL ,
         "slno" 			numeric(5,0)  ,			
			"amt" 			numeric(12,2)
         , PRIMARY KEY ("bill_detl_ix")       
		, FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt"
       ON DELETE  RESTRICT
       , FOREIGN KEY "bill_ix" ("bill_ix"
       ) REFERENCES "min"."tr_bill_pass"
       ON DELETE  RESTRICT
       );
grant all on "min"."tr_bill_pass_detl" to min_user;

//alter table min.df_item add("excise_rate" numeric(7,2),
//				  "cess_rate"	 numeric(7,2));







