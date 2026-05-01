drop table min.ti_elec_gen_detl
;
drop table min.ti_elec_gen
;
drop table min.ti_rent_gen
;

CREATE TABLE min.ti_rent_gen
(	min_uid 					varchar(50)  DEFAULT current user,
	min_mid 					varchar(50)  ,
	min_stat 				varchar(50)  ,
	rent_gen_ix 			numeric(18,0) NOT NULL ,
	prd_ix 					numeric(18,0) NOT NULL ,
	rent_elec_co_ix		numeric(18,0) NOT NULL ,
	co_ix 					numeric(18,0)  ,
	fa_ix 					numeric(18,0)	,
	adj_id					numeric(18,0)	,
	pb_ix						numeric(18,0)	,
	unit_ix					numeric(18,0)	,
   occu_rent_ac_ix    	numeric(18,0)  ,
	rent_bill_no			varchar(20)		,
	rent_bill_dt			date				,
	comp_1_amt	 			numeric(12,2)  ,
	comp_2_amt 				numeric(12,2)  ,
	comp_3_amt 				numeric(12,2)  ,
	comp_4_amt 				numeric(12,2)  ,
	comp_5_amt 				numeric(12,2)  ,
	tot_amt					numeric(12,2)	,
	PRIMARY KEY (rent_gen_ix)				, 
	FOREIGN KEY ti_rent_gen_f3 (rent_elec_co_ix) 
		REFERENCES min.df_co_rent_elec , 
	FOREIGN KEY ti_rent_gen_f1 (prd_ix) 
		REFERENCES min.df_rent_prd ,
	FOREIGN KEY ti_rent_gen_f2 (occu_rent_ac_ix) 
		REFERENCES min.df_ac,
	FOREIGN KEY ti_rent_gen_f4 (co_ix) 
		REFERENCES min.df_co
);

grant all on min.ti_rent_gen to min_user
;

CREATE TABLE min.ti_elec_gen
(	min_uid 					varchar(50)  DEFAULT current user,
	min_mid 					varchar(50)  ,
	min_stat 				varchar(50)  ,
	elec_gen_ix 			numeric(18,0) NOT NULL ,
	prd_ix 					numeric(18,0) NOT NULL ,
	rent_elec_co_ix		numeric(18,0) NOT NULL ,
	co_ix 					numeric(18,0)  ,
	fa_ix 					numeric(18,0)	,
	adj_id					numeric(18,0)	,
	pb_ix						numeric(18,0)	,
	unit_ix					numeric(18,0)	,
   occu_elec_ac_ix    	numeric(18,0)  ,
	elec_bill_no			varchar(20)		,
	elec_bill_dt			date				,
	total_amt				numeric(12,2)	,			
	PRIMARY KEY (elec_gen_ix)				, 
	FOREIGN KEY ti_elec_gen_f3 (rent_elec_co_ix) 
		REFERENCES min.df_co_rent_elec , 
	FOREIGN KEY ti_elec_gen_f1 (prd_ix)
		REFERENCES min.df_rent_prd ,
	FOREIGN KEY ti_elec_gen_f2 (occu_elec_ac_ix) 
		REFERENCES min.df_ac,
	FOREIGN KEY ti_elec_gen_f4 (co_ix) 
		REFERENCES min.df_co
);

grant all on min.ti_elec_gen to min_user
;

create table min.ti_elec_gen_detl
(
	elec_gen_detl_ix		numeric(18,0)	,
	elec_gen_ix 			numeric(18,0) NOT NULL ,
	elec_mtr_ix				numeric(18,0)	,
	elec_mtr_read_ix		numeric(18,0)	,
	read_dt					date				,
	prv_read_dt				date				,
	unit_read				numeric(12,0)	,
	prv_unit_read			numeric(12,0)	,
	unit_diff				numeric(12,0)	,
   meter_rent      	  	numeric(8,2)   ,
   defa_elec_rate  	  	numeric(8,2)   ,
	primary key	(elec_gen_detl_ix),
	foreign key elec_gen_detl_fk1	 (elec_mtr_ix)
		references min.df_elec_mtr,
	foreign key elec_gen_detl_fk2	 (elec_mtr_read_ix)
		references min.tr_elec_mtr_read
);

grant all on min.ti_elec_gen_detl to min_user
;
