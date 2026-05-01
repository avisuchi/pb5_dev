 
drop TABLE "min"."tr_inv" ;
create table "min"."tr_inv"
     (
			"min_uid" 			varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 			varchar(15)  ,
			"min_stat" 			varchar(15)  ,
			"inv_ix" 			bigint,
			"co_ix" 	   		numeric(18,0) not null,			
			"acyear_ix" 		numeric(18,0) not null,
			"inv_no" 			varchar(30)   not null,
         "inv_dt" 			date NOT NULL ,
			"co_no"				varchar(30) ,
			"chal_ix" 			bigint,
			"pb_ix"	   		numeric(18,0),
			"fa_ix"     		numeric(18,0),
			"adj_ix"    		numeric(18,0),	
			"chal_no"			varchar(30) ,
			"chal_dt"			date ,	
			"lr_no"				varchar(30),
			"lr_dt"				date,	
			"case_fr_no"  		varchar(15),
			"case_to_no"  		varchar(15),
			"destination" 		varchar(100) ,
			"transporter" 		varchar(100) ,
			"consignee"	  		varchar(100) ,
			"packed_in"	  		varchar(30),
			"weight"	     		varchar(30) ,
			"freight_to_pay" 	varchar(10)  ,                    	
			"freight_amt"		numeric(12,2),
         "pty_ix"    		bigint     NOT NULL ,			
			"gross_amt"	   	numeric(10,2)  ,
			"cd_allowed" 		varchar(10)  , 			
			"cd_amt" 	   	numeric(10,2)  ,
			"spl_disc_amt" 	numeric(10,2)  ,
			"cust_disc"		 	numeric(10,2)  ,
			"cust_disc_amt"	numeric(10,2)  ,
         "scheme_disc_amt" numeric(10,2)	,
			"st_ix" 				numeric(18,0)  ,
			"st_rate" 			numeric(10,2)  ,
			"st_amt" 			numeric(10,2)  ,
			"st_sc_rate" 		numeric(10,2)  ,
			"st_sc_amt" 		numeric(10,2)  ,
			"ro_amt" 			numeric(10,2)  ,
			"net_amt" 			numeric(10,2) NOT NULL ,                     	
			"narration" 		varchar(250),
         "rtlist_ix"    	bigint ,
         "pkg_chrg"      	numeric (10,2),
         "cust_ac_ix"   	numeric(18,0),
			"sale_ac_ix"		numeric(18,0) ,
         "agent_ix"        bigint,
         "due_date"        date,
         "due_days"        numeric(5,2),
         "adj_amt"         numeric(10,2),
         "permit_no"       varchar(20),
         "remarks"         varchar(1000)
       , PRIMARY KEY ("inv_ix")
   , FOREIGN KEY "pty_ix" ("pty_ix") REFERENCES "min"."df_pty"
   , FOREIGN KEY "st_ix" ("st_ix") REFERENCES "min"."df_st"
   , FOREIGN KEY "co_ix" ("co_ix") REFERENCES "min"."df_co"
	, FOREIGN KEY "chal_ix" ("chal_ix") REFERENCES "min"."tr_chal"
   , FOREIGN KEY "acyear_ix" ("acyear_ix") REFERENCES "min"."df_acyear"
   , FOREIGN KEY "fa_ix" ("fa_ix") REFERENCES "min"."tr_fa"
   , FOREIGN KEY "pb_ix" ("pb_ix") REFERENCES "min"."df_pb"
   , FOREIGN KEY "rtlist_ix" ("rtlist_ix") REFERENCES "min"."df_rtlist"
   , FOREIGN KEY "cust_ac_ix" ("cust_ac_ix") REFERENCES "min"."df_ac"
	, FOREIGN KEY "sale_ac_ix" ("sale_ac_ix") REFERENCES "min"."df_ac"
	, FOREIGN KEY "agent_ix" ("agent_ix") REFERENCES "min"."df_agent"
   );
 
grant all on "min"."tr_inv" to min_user;

create unique index "inv_no"
   on min.tr_inv
	(inv_no,acyear_ix) ;

 
drop table "min"."tr_inv_detl" ;
create table "min"."tr_inv_detl"
         (
			"inv_detl_ix" 			bigint  ,
			"inv_ix" 				bigint NOT NULL ,
			"slno" 					numeric(5,0)  NOT NULL ,
			"item_ix" 				bigint NOT NULL ,			
			"qnty" 					numeric(10,2) NOT NULL ,			
			"rate" 					numeric(10,2) NOT NULL ,			
			"amt" 					numeric(12,2) NOT NULL ,
			"spl_disc_rate"   	numeric(10,2)  ,
			"spl_disc_amt" 		numeric(10,2)  ,
         "scheme_disc_rate"  	numeric (10,2),
         "scheme_disc_amt"  	numeric(10,2),
			"cd_rate"				numeric(10,2)  ,
			"cd_amt"					numeric(10,2)  
        , PRIMARY KEY ("inv_detl_ix")
    , FOREIGN KEY "item_ix" ("item_ix") REFERENCES "min"."df_item"
    , FOREIGN KEY "inv_ix" ("inv_ix") REFERENCES "min"."tr_inv"
   );

grant all on "min"."tr_inv_detl" to min_user;

drop   table min.tr_inv_chal ;
create table min.tr_inv_chal

(inv_chal_ix 		bigint  ,
 inv_ix 				bigint NOT NULL ,
 slno					numeric(5,0)  NOT NULL ,
 chal_ix				bigint   
, PRIMARY KEY (inv_chal_ix)
, FOREIGN KEY inv_ix (inv_ix) REFERENCES min.tr_inv
, FOREIGN KEY chal_ix (chal_ix) REFERENCES min.tr_chal
)
;
grant all on min.tr_inv_chal to min_user
;

//drop table min.tr_mpurch_detl 
//;
//drop TABLE min.tr_mpurch 
//;

//drop table min.tr_mpurch_chal
//;

create table min.tr_mpurch
(
			min_uid 		varchar(50) NOT NULL DEFAULT current user,
			min_mid 		varchar(15)  ,
			min_stat 		varchar(15)  ,
			mpurch_ix 		bigint,
			co_ix 	   		numeric(18,0) not null,			
			acyear_ix 		numeric(18,0) not null,
			doc_no 			varchar(30)   not null,
			doc_dt 			date NOT NULL ,
			chal_ix 		bigint,
			pb_ix	   		numeric(18,0),
			fa_ix     		numeric(18,0),
	        	pty_ix    		bigint     NOT NULL ,			
			gross_amt	   	numeric(10,2)  ,
			adj1_amt		numeric(12,2),
			adj2_amt		numeric(12,2),
			adj3_amt		numeric(12,2),
			adj4_amt		numeric(12,2),
			adj5_amt		numeric(12,2),
			adj1_remarks		varchar(100),
			adj2_remarks		varchar(100),
			adj3_remarks		varchar(100),
			adj4_remarks		varchar(100),
			adj5_remarks		varchar(100),
			net_amt 		numeric(10,2) NOT NULL ,                     	
			narration 		varchar(250),
      	adj_ix    		numeric(18,0),	
		   	pty_ac_ix   		numeric(18,0),
			mpurch_ac_ix		numeric(18,0) 
   , PRIMARY KEY (mpurch_ix)
   , FOREIGN KEY pty_ix (pty_ix) REFERENCES min.df_pty
   , FOREIGN KEY co_ix (co_ix) REFERENCES min.df_co
   , FOREIGN KEY chal_ix (chal_ix) REFERENCES min.tr_chal
   , FOREIGN KEY acyear_ix (acyear_ix) REFERENCES min.df_acyear
   , FOREIGN KEY fa_ix (fa_ix) REFERENCES min.tr_fa
   , FOREIGN KEY pb_ix (pb_ix) REFERENCES min.df_pb
   , FOREIGN KEY pty_ac_ix (pty_ac_ix) REFERENCES min.df_ac
   , FOREIGN KEY mpurch_ac_ix (mpurch_ac_ix) REFERENCES min.df_ac
   )
;
 
grant all on min.tr_mpurch to min_user
;

create unique index doc_no
   on min.tr_mpurch
	(doc_no,acyear_ix) ;

 
create table min.tr_mpurch_detl
(
			mpurch_detl_ix 		bigint  ,
			mpurch_ix 		bigint NOT NULL ,
			slno 			numeric(5,0)  NOT NULL ,
			item_ix 		bigint NOT NULL ,			
			qnty 			numeric(10,2) NOT NULL ,			
			rate 			numeric(10,2) NOT NULL ,			
			amt 			numeric(10,2)  ,
         chal_ix     bigint 
    , PRIMARY KEY (mpurch_detl_ix)
    , FOREIGN KEY item_ix (item_ix) REFERENCES min.df_item
    , FOREIGN KEY mpurch_ix (mpurch_ix) REFERENCES min.tr_mpurch
    , FOREIGN KEY chal_ix (chal_ix) REFERENCES min.tr_chal
)
;

grant all on min.tr_mpurch_detl to min_user
;

create table min.tr_mpurch_chal

(mpurch_chal_ix 		bigint  ,
 mpurch_ix 				bigint NOT NULL ,
 slno						numeric(5,0)  NOT NULL ,
 chal_ix					bigint   
, PRIMARY KEY (mpurch_chal_ix)
, FOREIGN KEY mpurch_ix (mpurch_ix) REFERENCES min.tr_mpurch
, FOREIGN KEY chal_ix (chal_ix) REFERENCES min.tr_chal
)
;
grant all on min.tr_mpurch_chal to min_user
;

