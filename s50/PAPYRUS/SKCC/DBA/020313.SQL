//for SKCC 


ALTER TABLE min.df_cust_group ADD cr_limit numeric(12,2) NULL;

CREATE TABLE "min"."chal_inv_log_auid"
         (
			"min_uid" 	varchar(50) NOT NULL DEFAULT current user,
			"log_dt"		date not null default today(),
			"min_mid" 	varchar(15)  ,
			"min_stat" 	varchar(15)  ,
			"log_ix"		numeric(18,0) NOT NULL ,
			"change_ty" varchar(10),
			"org_uid"	varchar(50),
			"inv_ix" 	numeric(18,0) NOT NULL ,
			"inv_no" 	varchar(30) NOT NULL ,
         "inv_dt" 	date NOT NULL ,
			"cust_ix"	numeric(18,0) NOT NULL ,
			"bill_amt"	numeric(12,2),
			"narration" varchar(500),
			PRIMARY KEY (log_ix));

grant all on "min"."chal_inv_log_auid" to min_user;

//drop table "min"."df_inv_col_title";

CREATE TABLE "min"."df_inv_col_title"
         (
			"col_title" 		varchar(50),			
			PRIMARY KEY (col_title));

grant all on "min"."df_inv_col_title" to min_user;

alter table min.tr_chal_inv add(dely_fr_mill varchar(10),
										  dely_chrg_basis varchar(15),
										  dely_chrg_amt numeric(12,2));
		

alter table min.tr_indent add(dely_by_mill varchar(10));	

alter table min.tr_purch_detl add(size1 numeric(8,2),size2 numeric(8,2));




			