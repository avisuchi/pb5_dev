CREATE TABLE "min"."df_item"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "item_ix" numeric(18,0) NOT NULL ,
              "item_cd" varchar(15)  ,
              "item_title" varchar(50) NOT NULL ,
              "item_uom" varchar(10)  ,
              "item_type" varchar(10)  , 
	      "min_qnty" numeric(20,4) NOT NULL ,
              "max_qnty" numeric(20,4) NOT NULL ,
              "rol_qnty" numeric(20,4) NOT NULL ,
              "ord_qnty" numeric(20,4) NOT NULL ,             
              "notes" varchar(500)              
       , PRIMARY KEY ("item_ix"));
 
CREATE UNIQUE INDEX "itemcd"
        ON "min"."df_item"
        ("item_cd" );

grant all on min.df_item to min_user;

CREATE TABLE "min"."df_supp"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "supp_ix" numeric(18,0) NOT NULL ,
              "supp_cd" varchar(15)  NOT NULL,
              "supp_title" varchar(50)  ,
              "address"  varchar(250)  ,           
              "notes" varchar(100)              
       , PRIMARY KEY ("supp_ix")
	,unique("supp_cd"));


grant all on min.df_supp to min_user;


CREATE TABLE "min"."tr_rcpt"
                (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(15)  ,
		"min_stat" 	varchar(15)  ,
		"rcpt_ix" 	numeric(18,0) NOT NULL ,
		"co_ix" 	numeric(18,0) NOT NULL,
		"godown_ix" 	numeric(18,0),		
		"ref_no" 	varchar(15)  ,
		"doc_dt" 	date NOT NULL ,
		"supp_ix" 	numeric(18,0) NOT NULL ,		
		"particulars" 	varchar(250),						
               PRIMARY KEY ("rcpt_ix")
       , FOREIGN KEY "supp_ix" ("supp_ix")
        REFERENCES "min"."df_supp"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	);

grant all on "min"."tr_rcpt" to min_user;
 


CREATE TABLE "min"."tr_rcpt_detl"
                      (
			"rcpt_detl_ix" 	numeric(18,0), 
			"rcpt_ix" 	numeric(18,0) NOT NULL ,
			"slno" 		numeric(5,0)  NOT NULL ,
			"item_ix" 	numeric(18,0) NOT NULL ,				
			"qnty" 		numeric(12,2) NOT NULL			
              , PRIMARY KEY ("rcpt_detl_ix" )
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_item"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "rcpt_ix" ("rcpt_ix"
       ) REFERENCES "min"."tr_rcpt"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_rcpt_detl" to min_user; 


CREATE TABLE "min"."tr_issue"
                (
		"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
		"min_mid" 	varchar(15)  ,
		"min_stat" 	varchar(15)  ,
		"issue_ix" 	numeric(18,0) NOT NULL ,
		"co_ix" 	numeric(18,0) NOT NULL,
		"godown_ix" 	numeric(18,0),		
		"ref_no" 	varchar(15)  ,
		"doc_dt" 	date NOT NULL ,
		"contractor_ix"	numeric(18,0) NOT NULL ,		
		"particulars" 	varchar(250),						
               PRIMARY KEY ("issue_ix")
       , FOREIGN KEY "contractor_ix" ("contractor_ix")
        REFERENCES "min"."df_contractor"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "godown_ix" ("godown_ix")
       	 REFERENCES "min"."df_godown"
       	ON DELETE  RESTRICT
	);

grant all on "min"."tr_issue" to min_user;
 


CREATE TABLE "min"."tr_issue_detl"
                      (
			"issue_detl_ix" 	numeric(18,0), 
			"issue_ix" 	numeric(18,0) NOT NULL ,
			"slno" 		numeric(5,0)  NOT NULL ,
			"item_ix" 	numeric(18,0) NOT NULL ,				
			"qnty" 		numeric(12,2) NOT NULL			
              , PRIMARY KEY ("issue_detl_ix" )
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_item"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "issue_ix" ("issue_ix"
       ) REFERENCES "min"."tr_issue"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_issue_detl" to min_user; 