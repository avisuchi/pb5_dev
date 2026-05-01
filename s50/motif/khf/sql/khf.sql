//Item Info
drop table   "min"."df_hos_item" ;
  create table "min"."df_hos_item"
             ("min_uid" varchar(50)    NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50) ,
              "item_ix" numeric(18,0)  NOT NULL ,
              "item_cd" varchar(15)  ,
              "item_title" varchar(100)NOT NULL ,
              "item_uom" varchar(10) ,
              "item_type" varchar(10), 
	           "qty_per_uom" numeric(10,2) ,
              "size" varchar(20),
              "notes" varchar(500)              
       , PRIMARY KEY ("item_ix"));
 
CREATE UNIQUE INDEX "itemtitle"
        ON "min"."df_hos_item"
        ("item_title",
            "item_cd");

GRANT ALL ON min.df_hos_item TO min_user ;


////Price List info
//drop table "min"."df_prclst" ;
 create table "min"."df_prclst"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "prclst_ix" numeric(18,0) NOT NULL ,
              "prclst_title" varchar(100) NOT NULL ,
              "prclst_cd" varchar(15) ,
              "from_dt" date ,
              "notes" varchar(100)              
       , PRIMARY KEY ("prclst_ix"));

CREATE UNIQUE INDEX "prclst"
        ON "min"."df_prclst"
        ("prclst_title");

GRANT ALL ON min.df_prclst TO min_user ;


//Item Rate Info
//drop table "min"."df_rate" ;
create table "min"."df_rate"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "rate_ix" numeric(18,0) NOT NULL ,
              "item_ix" numeric(18,0)  NOT NULL ,
              "rate" numeric(10,2) NOT NULL ,
              "spl_disc_rate" numeric (10,2),
              "cd_rate" numeric(10,2),
              "prclst_ix"  numeric(18,0) NOT NULL ,          
              "notes" varchar(500)              
       , PRIMARY KEY ("rate_ix"),
	foreign key (item_ix) references min.df_hos_item(item_ix),
	foreign key (prclst_ix) references min.df_prclst(prclst_ix));

 GRANT ALL ON min.df_rate TO min_user ;

CREATE UNIQUE INDEX "prclst_item"
        ON "min"."df_rate"
        ("prclst_ix","item_ix");

///stax info
//drop table "min"."df_st" ;
 create table "min"."df_st"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "st_ix" numeric(18,0) NOT NULL ,
              "prn_no" numeric(3,0) NOT NULL ,
              "st_title" varchar(50) NOT NULL ,
              "st_rate" numeric(12,2)  ,
              "st_sc_rate" numeric(12,2)  ,
              "st_catg" varchar(15)  ,
              "st_decl_form_no" varchar(50)  ,
              "oth_st_rate" numeric(12,2)
       , PRIMARY KEY ("st_ix"));
 
CREATE UNIQUE INDEX "df_st unique (st_title)"
        ON "min"."df_st"
        ("st_title" );
 grant all on min.df_st to min_user ;

//drop table "min"."df_agent" ;
 create table "min"."df_agent"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "agent_ix" numeric(18,0) NOT NULL ,
              "agent_title" varchar(100) NOT NULL ,
              "agent_cd" varchar(15) ,
              "notes" varchar(100)              
       , PRIMARY KEY ("agent_ix"));

CREATE UNIQUE INDEX "agent"
        ON "min"."df_agent"
        ("agent_title");

GRANT ALL ON min.df_agent TO min_user ;

//Customer Info
//drop table "min"."df_cust" ;
create table "min"."df_cust"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "cust_ix" numeric(18,0) NOT NULL ,
              "ac_ix" numeric(18,0)  NOT NULL ,
              "cust_title" varchar(100) NOT NULL ,
              "cust_cd" varchar(100) ,
              "cust_add" varchar(250) ,
              "st_ix"  numeric(18,0) , 
              "prclst_ix"  numeric(18,0) , 
              "agent_ix"  numeric(18,0) , 
              "transporter" varchar(100),
              "notes" varchar(500),
              "state_cd" varchar(50),
              "bank_cd" varchar(250),
              "cust_st_no" varchar(100),
              "cust_cst_no" varchar(100)              
       , PRIMARY KEY ("cust_ix"),
	foreign key (ac_ix) references min.df_ac(ac_ix),
	foreign key (st_ix) references min.df_st(st_ix),
	foreign key (agent_ix) references min.df_agent(agent_ix),
	foreign key (prclst_ix) references min.df_prclst(prclst_ix));
 GRANT ALL ON min.df_cust TO min_user ;

//drop table min.df_transporter ;
create table min.df_transporter
(transporter varchar(100)
, PRIMARY KEY (transporter));
grant all on min.df_transporter to min_user ;

//Invoicing
 
//drop TABLE "min"."tr_inv" ;
create table "min"."tr_inv"
     (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"inv_ix" 	numeric(18,0) NOT NULL,
			"co_ix" 	   numeric(18,0) not null,			
			"acyear_ix" numeric(18,0) not null,
			"inv_no" 	varchar(30)   not null,
         "inv_dt" 	date NOT NULL ,
			"co_no"		varchar(30) ,
			"indent_ix" numeric(18,0),
			"pb_ix"	   numeric(18,0),
			"fa_ix"     numeric(18,0),
			"adj_ix"    numeric(18,0),	
			"chal_no"	varchar(30) ,
			"chal_dt"	date ,	
			"lr_no"		varchar(30),
			"lr_dt"		date,	
			"case_fr_no"  varchar(15),
			"case_to_no"  varchar(15),
			"destination" varchar(100) ,
			"transporter" varchar(100) ,
			"consignee"	  varchar(100) ,
			"packed_in"	  varchar(30),
			"weight"	     varchar(30) ,
			"freight_to_pay" varchar(10)  ,                    	
			"freight_amt"	numeric(12,2),
         "cust_ix"    	numeric(18,0)     NOT NULL ,			
			"gross_amt"	   numeric(10,2)  ,
			"cd_allowed" 	varchar(10)  , 			
			"cd_amt" 	   numeric(10,2)  ,
			"spl_disc_amt" numeric(10,2)  ,
         "scheme_disc_amt" numeric(10,2),
			"st_ix" 	numeric(18,0)  ,
			"st_rate" 	numeric(10,2)  ,
			"st_amt" 	numeric(10,2)  ,
			"st_sc_rate" 	numeric(10,2)  ,
			"st_sc_amt" 	numeric(10,2)  ,
			"ro_amt" 	numeric(10,2)  ,
			"net_amt" 	numeric(10,2) NOT NULL ,                     	
			"narration" 	varchar(250),
         "prclst_ix"    	numeric(18,0) not null,
         "pkg_chrg"      numeric (10,2),
         "cust_ac_ix"   	numeric(18,0) ,
        "godown_ix"     numeric (18,0)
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
	, FOREIGN KEY "prclst_ix" ("prclst_ix"
       ) REFERENCES "min"."df_prclst"
       ON DELETE  RESTRICT
		, FOREIGN KEY "cust_ac_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT,
                 foreign key "godown_ix" ("godown_ix")
         references "min"."df_godown"
       ON DELETE  RESTRICT
);
 
grant all on "min"."tr_inv" to min_user;

create unique index "inv_no"
   on min.tr_inv
(inv_no,acyear_ix) ;

 
//drop table "min"."tr_inv_detl" ;
create table "min"."tr_inv_detl"
                      (
			"inv_detl_ix" 		numeric(18,0) NOT NULL ,
			"inv_ix" 		numeric(18,0) NOT NULL ,
			"slno" 			numeric(5,0)  NOT NULL ,
			"item_ix" 		numeric(18,0) NOT NULL ,			
			"qnty" 			numeric(10,2) NOT NULL ,
			"rate_ix"		numeric(18,0) NOT NULL,
			"rate" 			numeric(10,2) NOT NULL ,			
			"amt" 			numeric(12,2) NOT NULL ,
			"spl_disc_rate"         numeric(10,2)  ,
			"spl_disc_amt" 	        numeric(10,2)  ,
         "scheme_disc_rate"  numeric (10,2),
         "scheme_disc_amt"  numeric(10,2),
			"cd_rate"		numeric(10,2)  ,
			"cd_amt"		numeric(10,2)  
              , PRIMARY KEY ("inv_detl_ix")
       , FOREIGN KEY "item_ix" ("item_ix"
       ) REFERENCES "min"."df_hos_item"
       ON DELETE  RESTRICT
	 , FOREIGN KEY "inv_ix" ("inv_ix"
       ) REFERENCES "min"."tr_inv"
       ON DELETE  RESTRICT
      , FOREIGN KEY "rate_ix" ("rate_ix")
       	 REFERENCES "min"."df_rate"
       	ON DELETE  RESTRICT );

grant all on "min"."tr_inv_detl" to min_user;