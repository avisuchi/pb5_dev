drop TABLE min.tr_cons ;

CREATE TABLE min.tr_cons
(
	min_uid       		varchar(50) NOT NULL default current user	,
	timestamp     		timestamp NULL DEFAULT timestamp,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	cons_ix       		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) NOT NULL,
	pb_ix 			numeric(18,0) ,
	ac_ix 			numeric(18,0) ,
	docno 				varchar(15) ,//internal trip id
	loading_dt 			date ,
	unloading_dt 			date ,
	vehicle_ix		numeric(18,0) ,
	item_ix			numeric(18,0) ,
	qnty_loaded		numeric(9,3)  NOT NULL,
	qnty_unloaded		numeric(9,3)  NOT NULL,
	route_ix			numeric(18,0) NULL,
	truck_owner_rt numeric(9,3)  NOT NULL,
	truck_fare 	numeric(9,3)  NOT NULL,
	exp_amt  	numeric(9,3) NOT NULL,
	exp_dt 	date ,
	exp_by_ix 	numeric(18,0) NULL,
	oth_exp_amt  numeric(9,3) NOT NULL,
	item_rate   numeric(10,0)  NOT NULL,
	item_amt   numeric(10,0)  NOT NULL,
	rst_no_load 		varchar(50) NULL,
	rst_no_unload 		varchar(50) NULL,
	fa_ix 			numeric(18,0) NULL,
	narration     		varchar(2000) NULL,
	adj_id        		numeric(18,0) NULL,
	mining_ch_no		varchar(50) NULL,
	mining_qnty		numeric(9,3) NOT NULL,
	mining_co_ac_ix	numeric(18,0) ,
	
	PRIMARY KEY (cons_ix));

grant all on min.tr_cons to min_user		;	



ALTER TABLE min.tr_cons
	ADD FOREIGN KEY co_ix (co_ix) 
	REFERENCES min.df_co (co_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY pb_ix (pb_ix) 
	REFERENCES min.df_pb (pb_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY ac_ix (ac_ix) 
	REFERENCES min.df_ac (ac_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY vehicle_ix (vehicle_ix) 
	REFERENCES min.df_vehicle (vehicle_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY item_ix (item_ix) 
	REFERENCES min.df_item (item_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY route_ix (route_ix) 
	REFERENCES min.df_route (route_ix)
;


ALTER TABLE min.tr_cons
	ADD FOREIGN KEY exp_by_ix (exp_by_ix) 
	REFERENCES min.df_ac (ac_ix)
;


ALTER TABLE min.tr_cons
	ADD FOREIGN KEY fa_ix (fa_ix) 
	REFERENCES min.tr_fa (fa_ix)
;

ALTER TABLE min.tr_cons
	ADD FOREIGN KEY mining_co_ac_ix (mining_co_ac_ix) 
	REFERENCES min.df_ac (ac_ix)
;


alter table min.df_vehicle add(ac_ix numeric(18,0));

ALTER TABLE min.df_vehicle
	ADD FOREIGN KEY ac_ix (ac_ix) 
	REFERENCES min.df_ac (ac_ix)
;

alter table min.df_vehicle add(veh_ac_ix numeric(18,0));

ALTER TABLE min.df_vehicle
	ADD FOREIGN KEY veh_ac_ix (veh_ac_ix) 
	REFERENCES min.df_ac (ac_ix)
;

alter table min.df_route add(ac_ix numeric(18,0));

ALTER TABLE min.df_route
	ADD FOREIGN KEY ac_ix (ac_ix) 
	REFERENCES min.df_ac (ac_ix)
;

alter table min.tr_cons add(fa2_ix numeric(18,0));


ALTER TABLE min.tr_cons
	ADD FOREIGN KEY fa2_ix (fa2_ix) 
	REFERENCES min.tr_fa (fa_ix)
;
