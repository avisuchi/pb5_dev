drop TABLE "min"."df_route" ;
          CREATE TABLE "min"."df_route"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "route_ix" numeric(18,0) NOT NULL ,
							"route_name" varchar(100)not null,
							"fr_dest" varchar(100)not null,
							"to_dest" varchar(100)not null,
							"km" 	numeric(10,0) NOT NULL ,	
							"transit_days" numeric(10,0) NOT NULL, 	
		       PRIMARY KEY ("route_ix"));
      
 
CREATE UNIQUE INDEX "route_r1"
        ON "min"."df_route"
        ("fr_dest","to_dest" );

grant all on "min"."df_route" to min_user ;


drop TABLE "min"."tr_return" ;
          CREATE TABLE "min"."tr_return"
                      ("min_uid" varchar(50) NOT NULL DEFAULT current user,
                     "min_mid" varchar(50)  ,
                     "min_stat" varchar(50)  ,
                     "return_ix" numeric(18,0) NOT NULL ,
                     "co_ix" numeric(18,0) NOT NULL , 
                      "ac_ix" numeric(18,0)   NOT NULL , 
                     "route_ix" numeric(18,0)   NOT NULL , 
                     "vehicle_ix" numeric(18,0)  NOT NULL ,  
		     "acyear_ix" numeric(18,0) NOT NULL ,
		    "cons_ix" numeric(18,0) NOT NULL , 
		     "fm_no" varchar(50) NOT NULL ,
			"einv_no" varchar(50)  ,
	             "load_dt" date NOT NULL ,
	  	 "target_dt" date ,
   	"actual_dt" date  ,
		     "freight_amt" numeric(10,2)  NOT NULL ,  
				"adv_amt" numeric(10,2)  NOT NULL ,  
				"comm_amt" numeric(10,2)  NOT NULL ,  
				"other_amt" numeric(10,2)  NOT NULL ,  
				"net_amt" numeric(10,2)  NOT NULL ,  
		     "remarks"varchar(500)  ,
	              PRIMARY KEY ("return_ix")
	, FOREIGN KEY "fk_tr_return_df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
	, FOREIGN KEY "fk_tr_return_df_acyear" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk_tr_return_df_consi" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "route_fk" ("route_ix"
       ) REFERENCES "min"."df_route"
       ON DELETE  RESTRICT
       , FOREIGN KEY "fk_tr_cons" ("cons_ix"
       ) REFERENCES "min"."tr_cons"
       ON DELETE  RESTRICT
       , FOREIGN KEY "veh_ix_fk" ("vehicle_ix"
       ) REFERENCES "min"."df_vehicle"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "fm_no_acyear"
        ON "min"."tr_return"
        ("fm_no" ,
       "acyear_ix" );


grant all on "min"."tr_return" to min_user ;





alter table "min"."tr_return" add ("rep_amt" numeric(10,2)  );
update "min"."tr_return"
set rep_amt = 0;
commit;
alter table "min"."tr_return" modify "rep_amt" numeric(10,2)  not null;


