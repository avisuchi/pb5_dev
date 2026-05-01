drop table min.tr_rcpt_chq_detl
;
drop table min.tr_rcpt_detl
;
drop table min.tr_rcpt
;
drop table min.tr_mtf_crnt
;
drop table min.tr_mtf_drnt
;

CREATE TABLE min.tr_mtf_crnt
      (min_uid 		varchar(50) NOT NULL DEFAULT current user,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       crnt_ix 		numeric(18,0) NOT NULL,
       co_ix 			numeric(18,0) NOT NULL,
       fa_ix 			numeric(18,0) ,
       pb_ix 			numeric(18,0) ,
       crnt_no 		varchar(15) ,
       crnt_dt 		date NOT NULL,      
       acyear_ix 		numeric(18,0) ,
       cust_ix 		bigint NOT NULL,
       drac_ix 		numeric(18,0) NOT NULL,       
       particulars 	varchar(500) ,
       amt 				numeric(17,2) NOT NULL,       
       aradj_ix 		numeric(18,0),
		 chal_ix			bigint
		, PRIMARY KEY ("crnt_ix")
		, FOREIGN KEY "drac_ix" ("drac_ix") REFERENCES "min"."df_ac"
		, FOREIGN KEY "acyear_ix" ("acyear_ix") REFERENCES "min"."df_acyear"    
		, FOREIGN KEY "co_ix" ("co_ix") REFERENCES "min"."df_co"       
		, FOREIGN KEY "cust_ix" ("cust_ix") REFERENCES "min"."df_pty"     
		, FOREIGN KEY "pb_ix" ("pb_ix") REFERENCES "min"."df_pb"
		, FOREIGN KEY "fa_ix" ("fa_ix") REFERENCES "min"."tr_fa" 
		, FOREIGN KEY "chal_ix" ("chal_ix") REFERENCES "min"."tr_chal"      
		);
grant all on min.tr_mtf_crnt to min_user;

CREATE TABLE min.tr_mtf_drnt
      (min_uid 		varchar(50) NOT NULL DEFAULT current user,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       drnt_ix 		numeric(18,0) NOT NULL,
       co_ix 			numeric(18,0) NOT NULL,
       fa_ix 			numeric(18,0) ,
       pb_ix 			numeric(18,0) ,
       drnt_no 		varchar(15) ,
       drnt_dt 		date NOT NULL,      
       acyear_ix 		numeric(18,0) ,
       cust_ix 		bigint NOT NULL,
       crac_ix 		numeric(18,0) NOT NULL,       
       particulars 	varchar(500) ,
       amt 				numeric(17,2) NOT NULL,       
       aradj_ix 		numeric(18,0),
		 chal_ix			bigint
		, PRIMARY KEY ("drnt_ix")
		, FOREIGN KEY "crac_ix" ("crac_ix") REFERENCES "min"."df_ac"
		, FOREIGN KEY "acyear_ix" ("acyear_ix") REFERENCES "min"."df_acyear"    
		, FOREIGN KEY "co_ix" ("co_ix") REFERENCES "min"."df_co"       
		, FOREIGN KEY "cust_ix" ("cust_ix") REFERENCES "min"."df_pty"     
		, FOREIGN KEY "pb_ix" ("pb_ix") REFERENCES "min"."df_pb"
		, FOREIGN KEY "fa_ix" ("fa_ix") REFERENCES "min"."tr_fa" 
		, FOREIGN KEY "chal_ix" ("chal_ix") REFERENCES "min"."tr_chal"      
		);
grant all on min.tr_mtf_drnt to min_user;

 
CREATE TABLE min.tr_rcpt
       (min_uid 		varchar(50) NOT NULL DEFAULT current user,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       rcpt_ix 		numeric(18,0) NOT NULL,
       co_ix 			numeric(18,0) NOT NULL,
       fa_ix 			numeric(18,0) ,
       pb_ix 			numeric(18,0) ,
       acyear_ix 		numeric(18,0) NOT NULL,
       rcpt_dt 		date NOT NULL,
       cust_ix 		bigint NOT NULL,
       amt 				numeric(15,2) NOT NULL,
       bankac_ix 		numeric(18,0) NOT NULL,
       perticular 	varchar(250) ,
       chq_no 			varchar(15) ,
       rcpt_no 		varchar(15) ,
       stmt_no 		varchar(15) ,
       cradj_amt 		numeric(15,2) ,
       rcpt_amt 		numeric(15,2),
		PRIMARY KEY ("rcpt_ix")
		, FOREIGN KEY "bankac_ix" ("bankac_ix") REFERENCES "min"."df_ac"       
		, FOREIGN KEY "acyear_ix" ("acyear_ix") REFERENCES "min"."df_acyear"       
		, FOREIGN KEY "co_ix" ("co_ix") REFERENCES "min"."df_co"       
		, FOREIGN KEY "cust_ix" ("cust_ix") REFERENCES "min"."df_pty"       
		, FOREIGN KEY "pb_ix" ("pb_ix") REFERENCES "min"."df_pb"       
		, FOREIGN KEY "fa_ix" ("fa_ix") REFERENCES "min"."tr_fa"       
		);
grant all on "min"."tr_rcpt" to min_user;
 
CREATE UNIQUE INDEX rcpt_no  ON min.tr_rcpt (rcpt_no,acyear_ix );
 
CREATE TABLE min.tr_rcpt_detl
       (rcpt_detl_ix 	numeric(18,0) NOT NULL,
       rcpt_ix 			numeric(18,0) NOT NULL,
       rcpt_slno 			numeric(7,0) NOT NULL,
       aradj_ix 			numeric(18,0) ,
       adj_amt 			numeric(15,2) NOT NULL,
       cradj_ix			numeric(18,0) ,
       chq_slno 			numeric(7,0) , 
		PRIMARY KEY ("rcpt_detl_ix")
		, FOREIGN KEY "rcpt_ix" ("rcpt_ix") REFERENCES "min"."tr_rcpt"       
		);
 
grant all on  "min"."tr_rcpt_detl" to min_user; 

CREATE TABLE min.tr_rcpt_chq_detl
       (chq_detl_ix 		numeric(18,0) NOT NULL,
       rcpt_ix 			numeric(18,0) NOT NULL,
       chq_slno 			numeric(7,0) NOT NULL,
       chq_no 				varchar(50) ,
       chq_dt 				date ,
       drawee_bank 		varchar(50) ,
       inst_type 			varchar(10) ,
       amt numeric(15,2) NOT NULL, 
		PRIMARY KEY ("chq_detl_ix")
		, FOREIGN KEY "rcpt_ix" ("rcpt_ix") REFERENCES "min"."tr_rcpt"       
		);

grant all on  "min"."tr_rcpt_chq_detl" to min_user;
