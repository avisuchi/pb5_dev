drop table min.tr_crnt ;

drop table min.tr_mtf_crnt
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



drop table min.tr_mtf_drnt
;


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

alter table min.df_pty add(city_cd varchar(50));   

alter table min.tr_inv add(remarks varchar(1000));   
  
  