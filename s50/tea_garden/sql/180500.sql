drop table "min"."tr_py_khurcha";
drop table "min"."tr_py_khurcha_detl";

CREATE TABLE "min"."tr_py_khurcha"
			("min_uid" 	varchar(50)  DEFAULT current user,
			"min_mid" 		varchar(50)  ,
			"min_stat" 		varchar(50)  ,
			"khurcha_ix"	numeric(18,0) NOT NULL ,
			"ref_no" 		varchar(15),			
			"docdt" 			date  ,
			"book_ix"		numeric(18,0) NOT NULL ,			
			"co_ix" 			numeric(18,0)  ,					
			"pb_ix" 			numeric(18,0)  ,
			"fa_ix" 			numeric(18,0)  ,			
			"cr_ac_ix" 		numeric(18,0)  ,			
			"tot_amt"		numeric(12,2),
			"narration" 	varchar(500)  
			, PRIMARY KEY ("khurcha_ix")
			, FOREIGN KEY "co_ix" ("co_ix"
			) REFERENCES "min"."df_co"
			ON DELETE  RESTRICT
			, FOREIGN KEY "book_ix" ("book_ix"
			) REFERENCES "min"."df_book"
			ON DELETE  RESTRICT
			);
grant all on  "min"."tr_py_khurcha" to min_user;

CREATE TABLE "min"."tr_py_khurcha_detl"
				 (
				"khurcha_ix" 		numeric(18,0) ,
				"khurcha_detl_ix" numeric(18,0) NOT NULL ,
				"slno"			numeric(5,0) ,
				"emp_ix" 		numeric(18,0) NOT NULL ,				
				"amt" 			numeric(12,2)  				
	  , PRIMARY KEY ("khurcha_detl_ix")	
	, FOREIGN KEY "emp_ix" ("emp_ix"
	) REFERENCES "min"."df_py_emp"
	ON DELETE  RESTRICT
	, FOREIGN KEY "khurcha_ix" ("khurcha_ix"
	) REFERENCES "min"."tr_py_khurcha"
	ON DELETE  RESTRICT
	);
	
grant all on "min"."tr_py_khurcha_detl" to min_user ;