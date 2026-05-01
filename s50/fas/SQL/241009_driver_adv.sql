alter table min.tr_driver add(destination_ix numeric(18,0),
										disel_amt numeric(10,2) not null,
										cash_amt	numeric(10,2) not null,	
										gross_adv numeric(10,2)not null);
alter table	 min.tr_driver
	add foreign key fk_dest_ix (destination_ix)	
		references min.df_destination (destination_ix)			
			on delete restrict	;


alter table min.tr_driver modify vehicle_ix null;
alter table min.tr_driver modify emp_driver_ix  null ;	

alter table min.tr_driver drop foreign key  fk_vehicle_ix ;
alter table min.tr_driver drop foreign key  vehicle_ix ;

CREATE unique INDEX "drv_adv"
        ON "min"."tr_driver"
      	  ("destination_ix","date_from","stop_date" );

drop table "min"."tr_drv_adv"	;

CREATE TABLE "min"."tr_drv_adv"
(
	"min_uid"       		varchar(50) NOT NULL DEFAULT current user,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"drv_adv_ix" 			numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NOT NULL,
	"pb_ix" 			numeric(18,0) NOT NULL,
	"site_ix" 			numeric(18,0) NULL,
	"fa_ix" 			numeric(18,0) NULL,
	"ref_no"        		varchar(15) NULL,
	"drv_adv_date"       		date NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"acyear_ix"     		numeric(18,0) NOT NULL,
	"vehicle_ix"     		numeric(18,0) NULL,
	"destination_ix"     		numeric(18,0) NULL,
	"disel_amt" numeric(10,2) not null,
	"cash_amt"	numeric(10,2) not null,	
	"gross_adv" numeric(10,2)not null,
	PRIMARY KEY ("drv_adv_ix")
, FOREIGN KEY "fk_df_co" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_df_pb" ("pb_ix"
       ) REFERENCES "min"."df_pb"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_tr_fa" ("fa_ix"
       ) REFERENCES "min"."tr_fa"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_df_acyear" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_df_vehicle" ("vehicle_ix"
       ) REFERENCES "min"."df_vehicle"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_df_destination" ("destination_ix"
       ) REFERENCES "min"."df_destination"
       ON DELETE  RESTRICT
);

grant all on "min"."tr_drv_adv" to min_user ;
drop table "min"."tr_drv_adv_detl"	;

CREATE TABLE "min"."tr_drv_adv_detl"
(
	"drv_adv_ix" 			numeric(18,0) NOT NULL,
	"drv_adv_detl_ix"    		numeric(18,0) NOT NULL,
	"ac_ix" 			numeric(18,0) NOT NULL,
	"drcr"  			char(1) NOT NULL,
	"amt"   			numeric(15,2) NOT NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	"cq_no" 			varchar(20) NULL,
	"cq_clg_dt"     		date NULL,
	"cost_ix"       		numeric(18,0) NULL,
	"adj_id"        		numeric(18,0) NULL,
	"orig_adj_id"   		numeric(18,0) NULL,
	"print_summary" 		varchar(10) NULL,
	"slno"  			numeric(5,0) NULL,
	PRIMARY KEY ("drv_adv_detl_ix")
, FOREIGN KEY "fk_tr_drv_adv" ("drv_adv_ix"
       ) REFERENCES "min"."tr_drv_adv"
       ON DELETE  RESTRICT
, FOREIGN KEY "fk_df_ac" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
);
grant all on "min"."tr_drv_adv_detl" to min_user ;

alter table min.tr_drv_adv add(inv_dt date,
										qty numeric(10,3));
