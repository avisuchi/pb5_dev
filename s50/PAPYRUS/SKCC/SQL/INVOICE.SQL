//Invoicing
 
CREATE TABLE "min"."tr_inv"
                      (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"inv_ix" 	numeric(18,0) NOT NULL ,
			"co_ix" 		numeric(18,0) not null,			
			"acyear_ix" numeric(18,0) not null,
			"inv_no" 	varchar(30) NOT NULL ,
         "inv_dt" 	date NOT NULL ,
			"co_no"		varchar(30) ,
			"indent_ix" numeric(18,0),
			"pb_ix"	  numeric(18,0),
			"fa_ix"   numeric(18,0),
			"adj_ix"  numeric(18,0),	
			"chal_no"	varchar(30) ,
			"chal_dt"	date ,	
			"lr_no"		varchar(30),
			"lr_dt"		date,	
			"case_fr_no" varchar(15),
			"case_to_no" varchar(15),
			"destination"	varchar(100) ,
			"transporter"  varchar(100) ,
			"consignee"		varchar(100) ,
			"packed_in"		varchar(30),
			"weight"			varchar(30) ,
			"freight_to_pay" varchar(10)  ,                    	
			"freight_amt"		numeric(12,0),
         "cust_ix" 			numeric(18,0) NOT NULL ,			
			"gross_amt"		numeric(10,2)  ,
			"cd_allowed" 	varchar(10)  , 			
			"cd_amt" 	numeric(10,2)  ,
			"spl_disc_amt" numeric(10,2)  ,
			"st_ix" 	numeric(18,0)  ,
			"st_rate" 	numeric(10,2)  ,
			"st_amt" 	numeric(10,2)  ,
			"st_sc_rate" 	numeric(10,2)  ,
			"st_sc_amt" 	numeric(10,2)  ,
			"ro_amt" 	numeric(10,2)  ,
			"net_amt" 	numeric(10,2) NOT NULL ,                     	
			"narration" 	varchar(250)
         , PRIMARY KEY ("inv_ix")
       , FOREIGN KEY "cust_ix" ("cust_ix"
       ) REFERENCES "min"."df_cust"
       ON DELETE  RESTRICT
       , FOREIGN KEY "st_ix" ("st_ix"
       ) REFERENCES "min"."df_st"
       ON DELETE  RESTRICT	
       , FOREIGN KEY "co_ix" ("co_ix")
       	 REFERENCES "min"."df_co"
       	ON DELETE  RESTRICT		
	, FOREIGN KEY "acyear_ix" ("acyear_ix")
       	 REFERENCES "min"."df_acyear"
       	ON DELETE  RESTRICT
	, FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
	, FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
	);
 
grant all on "min"."tr_inv" to min_user;
 
CREATE TABLE "min"."tr_inv_detl"
                      (
			"inv_detl_ix" 		numeric(18,0) NOT NULL ,
			"inv_ix" 		numeric(18,0) NOT NULL ,
			"slno" 			numeric(5,0)  ,
			"item_ix" 		numeric(18,0) NOT NULL ,			
			"qnty" 			numeric(10,2) NOT NULL ,
			"rate_ix"		numeric(18,0) NOT NULL,
			"rate" 			numeric(10,2) NOT NULL ,			
			"amt" 			numeric(12,2) NOT NULL ,
			"spl_disc_rate" numeric(10,2)  ,
			"spl_disc_amt" 	numeric(10,2)  ,
			"cd_rate"		numeric(10,2)  ,
			"cd_amt"			numeric(10,2)  
              , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_item"
       ON DELETE  RESTRICT
	 , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_inv"
       ON DELETE  RESTRICT
      , FOREIGN KEY "rate_ix" ("rate_ix")
       	 REFERENCES "min"."df_rate"
       	ON DELETE  RESTRICT );

grant all on "min"."tr_inv_detl" to min_user;