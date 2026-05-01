//Company Info
CREATE TABLE "min"."df_co"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	 "co_ix" numeric(18,0) NOT NULL ,
             	 "co_cd" varchar(15)  ,
             	 "co_title" varchar(50) NOT NULL ,
             	 "address" varchar(200)  ,
             	 "notes" varchar(500),
		 unique	(co_cd,co_title),
       		 PRIMARY KEY ("co_ix"));
grant all on "min"."df_co" to min_user;

//Site Info
CREATE TABLE "min"."df_site"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"site_ix" numeric(18,0) NOT NULL ,
		"site_cd" varchar(15) ,
                "site_title" varchar(100),
		"co_ix" numeric(18,0),
		unique	(site_cd,site_title)
       	, PRIMARY KEY ("site_ix")
	, FOREIGN KEY "co_ix"("co_ix") 
	REFERENCES "min"."df_co"
	ON DELETE RESTRICT);

grant all on "min"."df_site" to min_user;

// Break down info 

CREATE TABLE "min"."df_breakdown"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"breakdown_ix" numeric(18,0) NOT NULL ,
		"breakdown_cd" varchar(15),
                "bkdn_reason" varchar(100)
        , PRIMARY KEY ("breakdown_ix"));

grant all on "min"."df_breakdown" to min_user;


//Expense heads

CREATE TABLE "min"."df_exphd"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
             	"exphd_ix" numeric(18,0) NOT NULL ,
		"exphd_cd" varchar(15) NOT NULL ,
              	"exphd_title" varchar(100)
       , PRIMARY KEY ("exphd_ix"));

grant all on "min"."df_exphd" to min_user;


// Budget info

CREATE TABLE "min"."df_budget"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"budget_ix" numeric(18,0) NOT NULL ,
             	"site_ix" numeric(18,0) NOT NULL ,		
                "exphd_ix" numeric(18,0) NOT NULL ,
                "bud_amt" numeric(13,2)  ,
                "bud_categ" varchar(15),
		unique	("site_ix","exphd_ix")
              , PRIMARY KEY ("budget_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       , FOREIGN KEY "exphd_ix" ("exphd_ix"
       ) REFERENCES "min"."df_exphd"
       ON DELETE  RESTRICT);

grant all on "min"."df_budget" to min_user;


// Comment 

CREATE TABLE "min"."df_comments"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"comment_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,
                "date" date NOT NULL ,
                "comments" varchar(500)
              , PRIMARY KEY ("comment_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       );

grant all on "min"."df_comments" to min_user;

//Dozer Info

CREATE TABLE "min"."df_dozer"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"dozer_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,
		"dozer_cd" varchar(15) NOT NULL ,
                "model" varchar(50)  ,
                "no_of_shift" numeric(1,0) NOT NULL ,
                "hr_per_shift" numeric(2,0),
		unique("site_ix","dozer_cd")
              , PRIMARY KEY ("dozer_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       );

grant all on "min"."df_dozer" to min_user;


//Excavator info

CREATE TABLE "min"."df_excavator"
                  (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"excavator_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,
		"excavator_cd" varchar(15) NOT NULL ,
                "model" varchar(50)  ,
                "no_of_shift" numeric(1,0) NOT NULL ,
                "hr_per_shift" numeric(2,0),
		unique("site_ix","excavator_cd")
              , PRIMARY KEY ("excavator_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       );

grant all on "min"."df_excavator" to min_user;


//Dumper Info

CREATE TABLE "min"."df_dumper"
                 (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"dumper_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,
		"dumper_cd" varchar(15) NOT NULL ,
                "model" varchar(50)  ,                
                "capacity" numeric(12,2),
		unique("site_ix","dumper_cd")
              , PRIMARY KEY ("dumper_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       );

grant all on "min"."df_dumper" to min_user;


//Production

CREATE TABLE "min"."tr_production"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"production_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,
		"date" date NOT NULL,
		"production" numeric(13,2)
              , PRIMARY KEY ("production_ix")
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT
       );

grant all on "min"."tr_production" to min_user;


//Dozer break Down

CREATE TABLE "min"."tr_dozer_bkdn"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"doz_bkdn_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,		
                "dozer_ix" numeric(18,0) NOT NULL ,
                "Date" date NOT NULL ,
                "shift_no" numeric(1,0) NOT NULL ,
                "breakdown_ix" numeric(18,0) NOT NULL ,
                "particular" varchar(200)  ,
                "time" time 
              , PRIMARY KEY ("doz_bkdn_ix")
       , FOREIGN KEY "breakdown_ix" ("breakdown_ix"
       ) REFERENCES "min"."df_breakdown"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dozer_ix" ("dozer_ix"
	) REFERENCES "min"."df_dozer"
       ON DELETE  RESTRICT
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT);

grant all on "min"."tr_dozer_bkdn" to min_user;

//Dumper Break Down

CREATE TABLE "min"."tr_dumper_bkdn"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"dump_bkdn_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,		
                "dumper_ix" numeric(18,0) NOT NULL ,
                "Date" date NOT NULL ,
                "shift_no" numeric(1,0) NOT NULL ,
                "breakdown_ix" numeric(18,0) NOT NULL ,
                "particular" varchar(200)  ,
                "time" time 
              , PRIMARY KEY ("dump_bkdn_ix")
       , FOREIGN KEY "breakdown_ix" ("breakdown_ix"
       ) REFERENCES "min"."df_breakdown"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dumper_ix" ("dumper_ix"
	) REFERENCES "min"."df_dumper"
       ON DELETE  RESTRICT
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT);

grant all on "min"."tr_dumper_bkdn" to min_user;


//Excavator Break Down

CREATE TABLE "min"."tr_excav_bkdn"
                (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"excav_bkdn_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,		
                "excavator_ix" numeric(18,0) NOT NULL ,
                "Date" date NOT NULL ,
                "shift_no" numeric(1,0) NOT NULL ,
                "breakdown_ix" numeric(18,0) NOT NULL ,
                "particular" varchar(200)  ,
                "time" time 
              , PRIMARY KEY ("excav_bkdn_ix")
       , FOREIGN KEY "breakdown_ix" ("breakdown_ix"
       ) REFERENCES "min"."df_breakdown"
       ON DELETE  RESTRICT
       , FOREIGN KEY "excavator_ix" ("excavator_ix"
	) REFERENCES "min"."df_excavator"
       ON DELETE  RESTRICT
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT);

grant all on "min"."tr_excav_bkdn" to min_user;

//Dumper Trip

CREATE TABLE "min"."tr_dumper_trp"
               (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"dump_trp_ix" numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,		
                "dumper_ix" numeric(18,0) NOT NULL ,
                "Date" date NOT NULL ,
                "shift_no" numeric(1,0) NOT NULL ,
		"no_of_trip" numeric(5,0),
                "excavator_ix" numeric(18,0) NOT NULL                 
              , PRIMARY KEY ("dump_trp_ix")
       , FOREIGN KEY "excavator_ix" ("excavator_ix"
       ) REFERENCES "min"."df_excavator"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dumper_ix" ("dumper_ix"
	) REFERENCES "min"."df_dumper"
       ON DELETE  RESTRICT
       , FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT);

grant all on "min"."tr_dumper_trp" to min_user;

//Expenses

CREATE TABLE "min"."tr_expense"
                      (
		"min_uid" varchar(50) NOT NULL DEFAULT current user,              
             	"min_mid" varchar(50)  ,
              	"min_stat" varchar(50)  ,
		"expense_ix" numeric(18,0) NOT NULL ,
		"exphd_ix"  numeric(18,0) NOT NULL ,
		"site_ix" numeric(18,0) NOT NULL ,		
                "dumper_ix" numeric(18,0) ,
		"excavator_ix" numeric(18,0),
		"dozer_ix" numeric(18,0) ,
                "ref_no"  varchar(15) NOT NULL ,
		"Date" date NOT NULL ,                
		"amount" numeric(15,2),
		"qnty" numeric(6,2),
		"particular" varchar(250)		                               
              , PRIMARY KEY ("expense_ix")
       , FOREIGN KEY "excavator_ix" ("excavator_ix"
       ) REFERENCES "min"."df_excavator"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dumper_ix" ("dumper_ix"
	) REFERENCES "min"."df_dumper"
       ON DELETE  RESTRICT
	, FOREIGN KEY "dozer_ix" ("dozer_ix"
	) REFERENCES "min"."df_dozer"
       ON DELETE  RESTRICT
       , FOREIGN KEY "exphd_ix" ("exphd_ix"
	) REFERENCES "min"."df_exphd"
       ON DELETE  RESTRICT
	, FOREIGN KEY "site_ix" ("site_ix"
       ) REFERENCES "min"."df_site"
       ON DELETE  RESTRICT);

grant all on "min"."tr_expense" to min_user;

CREATE VIEW min.vtr_dump_exp 
	("site_ix","exphd_ix","dumper_ix","ref_no","date","amount","qnty","particular") 
as
	(SELECT "min"."tr_expense"."site_ix",   
         "min"."tr_expense"."exphd_ix",   
         "min"."tr_expense"."dumper_ix",   
         "min"."tr_expense"."ref_no",   
         "min"."tr_expense"."date",   
         "min"."tr_expense"."amount",   
         "min"."tr_expense"."qnty",   
         "min"."tr_expense"."particular"  
    FROM "min"."tr_expense"  
   WHERE "min"."tr_expense"."dumper_ix" is not null);

CREATE VIEW min.vtr_excav_exp 
	("site_ix","exphd_ix","excavator_ix","ref_no","date","amount","qnty","particular") 
as
	(SELECT "min"."tr_expense"."site_ix",   
         "min"."tr_expense"."exphd_ix",   
         "min"."tr_expense"."excavator_ix",   
         "min"."tr_expense"."ref_no",   
         "min"."tr_expense"."date",   
         "min"."tr_expense"."amount",   
         "min"."tr_expense"."qnty",   
         "min"."tr_expense"."particular"  
    FROM "min"."tr_expense"  
   WHERE "min"."tr_expense"."excavator_ix" is not null);

CREATE VIEW min.vtr_excav_work
		(
		"site_ix",   
         	"dumper_ix",   
         	"excavator_ix",   
         	"date",   
         	"shift_no",   
         	"no_of_trip",   
         	"capacity",   
         	"work_done",
		"bkdn_min",
		"bkdn_hr")
	AS

	(SELECT "min"."tr_dumper_trp"."site_ix",   
        	 "min"."tr_dumper_trp"."dumper_ix",   
	         "min"."tr_dumper_trp"."excavator_ix",   
	         "min"."tr_dumper_trp"."date",   
	         "min"."tr_dumper_trp"."shift_no",   
	         "min"."tr_dumper_trp"."no_of_trip",   
	         "min"."df_dumper"."capacity",   
        	 no_of_trip * capacity,
		
		 (SELECT sum(minute("min"."tr_excav_bkdn"."time") )  
	    	   FROM "min"."tr_excav_bkdn"   
		  WHERE ("min"."tr_excav_bkdn"."excavator_ix" = "min"."tr_dumper_trp"."excavator_ix") and
			("min"."tr_excav_bkdn"."date" = "min"."tr_dumper_trp"."date") and
			("min"."tr_excav_bkdn"."shift_no" = "min"."tr_dumper_trp"."shift_no") ) as minute,

		(SELECT sum(hour("min"."tr_excav_bkdn"."time") )  
	    	   FROM "min"."tr_excav_bkdn"   
		  WHERE ("min"."tr_excav_bkdn"."excavator_ix" = "min"."tr_dumper_trp"."excavator_ix") and
			("min"."tr_excav_bkdn"."date" = "min"."tr_dumper_trp"."date") and
			("min"."tr_excav_bkdn"."shift_no" = "min"."tr_dumper_trp"."shift_no") ) as hour 
   
	 FROM "min"."df_dumper",   
	      "min"."tr_dumper_trp"  
	WHERE ( "min"."tr_dumper_trp"."dumper_ix" = "min"."df_dumper"."dumper_ix" ) 
	)

