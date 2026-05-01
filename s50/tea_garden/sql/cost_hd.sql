//cost head

drop table "min"."df_cost" ;
drop table "min"."df_section" ;

CREATE TABLE "min"."df_cost"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" 		varchar(50)  ,
              "min_stat" 		varchar(50)  ,
              "cost_ix" 		numeric(18,0) NOT NULL ,
              "cost_cd" 		varchar(15)  ,
              "cost_title" 	varchar(50) NOT NULL ,
              "cost_type" 		varchar(10)  ,
				  "category"  		varchar(50),
				  "sub_category" 	varchar(50),
				  "basic_rate"  	numeric(12,2) NOT NULL, 
		  		  "extra_rate" 	numeric(12,2) NOT NULL,
		  		  "is_plucking"	varchar(15) , 
		  		  "task_qnty"  	numeric(12,2),
				  "monthly_rate"	numeric(12,2),	
              "notes" 		   varchar(200),
              "ac_ix"         numeric (18,0)
       		, PRIMARY KEY ("cost_ix"));

grant all on "min"."df_cost" to min_user ; 

alter table "min"."df_cost" add "monthly_rate"	numeric(12,2);
alter table min.df_cost add(FOREIGN KEY "ac_ix" ("ac_ix") REFERENCES "min"."df_ac");

CREATE TABLE "min"."df_section"
			("min_uid" 			varchar(50)  DEFAULT current user,
			"min_mid" 			varchar(50)  ,
			"min_stat" 			varchar(50)  ,
			"section_ix" 		numeric(18,0) NOT NULL ,
			"section_cd"  		varchar(15),
			"section_title" 	varchar(50) NOT NULL ,
			"area"				numeric(10,2),
			"prun_style"		varchar(50),
			"yr_of_plant"		varchar(200),
			"category"			varchar(50),
			"sub_category"		varchar(50),
			"note"            varchar(200)  
			, PRIMARY KEY ("section_ix"));

grant all on "min"."df_section" to min_user ;

alter table min.tr_fa_detl add(section_ix numeric(18,0)
					, FOREIGN KEY "section_ix" ("section_ix"
					) REFERENCES "min"."df_section"
					ON DELETE  RESTRICT);


