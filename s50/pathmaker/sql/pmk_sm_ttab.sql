// //  Pathmaker : SQL's for Site Maintenance ( Only Transaction Tables)	// //

//	//	Latest Updation On : 11th September 2003										//	//



//Daily Activity Completion Details

drop table	min.tr_act_compl_hdr		;

create table	min.tr_act_compl_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_compl_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	compl_date			date														,
	notes					varchar(200)											,	
	primary key (act_compl_hdr_ix)											,	
	foreign key actcompl_hdr_co_fk (co_ix) references min.df_co (co_ix)					
);

grant all on min.tr_act_compl_hdr	to min_user		;	


drop table	min.tr_act_compl		;

create table	min.tr_act_compl						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_compl_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	entry_date			date														,
	act_ix				numeric(18,0)											,
	compl_qnty			numeric(12,2)											,
	compl_date			date														,
	chainage_fr			varchar(20)												,
	chainage_to			varchar(20)												,
	notes					varchar(200)											,	
	location_ix			numeric(18,0)											,	
	act_compl_hdr_ix	numeric(18,0)											,
	slno					numeric(18,0)											,
	primary key (act_compl_ix)													,	
	foreign key actcompl_master_fk (act_compl_hdr_ix) references min.df_act_compl_hdr (act_compl_hdr_ix)	,	
	foreign key actcompl_co_fk (co_ix) references min.df_co (co_ix)													,	
	foreign key actcompl_act_fk (act_ix) references min.df_act (act_ix)												,
	foreign key actcompl_loc_fk (location_ix) references min.df_location (location_ix)			
);

grant all on min.tr_act_compl	to min_user		;	



//Activity wise Billing Qnty.

drop table	min.tr_act_bill_hdr		;

create table	min.tr_act_bill_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_bill_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	bill_date			date														,
	notes					varchar(200)											,	
	primary key (act_bill_hdr_ix)												,
	foreign key actbill_hdr_co_fk (co_ix) references min.df_co (co_ix)			
);

grant all on min.tr_act_bill_hdr	to min_user		;	


drop table	min.tr_act_bill		;

create table	min.tr_act_bill						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_bill_ix			numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	entry_date			date														,
	act_ix				numeric(18,0)											,
	location_ix			numeric(18,0)											,	
	bill_qnty			numeric(12,2)											,
	bill_date			date														,
	notes					varchar(200)											,	
	act_bill_hdr_ix	numeric(18,0)											,
	slno					numeric(18,0)											,
	primary key (act_bill_ix)													,
	foreign key actbill_master_fk (act_bill_hdr_ix) references min.df_act_bill_hdr (act_bill_hdr_ix)	,		
	foreign key actbill_co_fk (co_ix) references min.df_co (co_ix)													,		
	foreign key actbill_act_fk (act_ix) references min.df_act (act_ix)											,		
	foreign key actbill_loc_fk (location_ix) references min.df_location (location_ix)						
);

grant all on min.tr_act_bill	to min_user		;	



//Daily Working Details ( Equipments )

drop table	min.tr_daily_wkg_hdr		;

create table	min.tr_daily_wkg_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_wkg_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	doc_date				date														,
	primary key (daily_wkg_hdr_ix)											,	
	foreign key dw_hdr_co_fk (co_ix) references min.df_co (co_ix)	
);

grant all on min.tr_daily_wkg	to min_user		;	


drop table	min.tr_daily_wkg		;

create table	min.tr_daily_wkg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_wkg_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	doc_date				date														,
	shift					varchar(3)												,
	act_ix				numeric(18,0)											,
	equip_ix				numeric(18,0)											,
	chainage_fr			varchar(20)												,
	chainage_to			varchar(20)												,
	tot_hours			numeric(12,2)											,
	tot_trips			numeric(5,0)											,
	distance				numeric(10,2)											,
	soil_type			varchar(50)												,
	qnty					numeric(12,2)											,
	borrow_area			varchar(50)												,
	remarks				varchar(200)											,	
	hours_trips			varchar(3)												,
	daily_wkg_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											,
	primary key (daily_wkg_ix)													,	
	foreign key dw_master_fk (daily_wkg_hdr_ix) references min.df_daily_wkg_hdr (daily_wkg_hdr_ix)	,
	foreign key dw_co_fk (co_ix) references min.df_co (co_ix)													,
	foreign key dw_act_fk (act_ix) references min.df_act (act_ix)												,		
	foreign key dw_equip_fk (equip_ix) references min.df_equip (equip_ix)												
);

grant all on min.tr_daily_wkg	to min_user		;	



//Daily Working Details ( Labours )

drop table	min.tr_daily_lab_wkg		;

create table	min.tr_daily_lab_wkg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_lab_wkg_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	doc_date				date														,
	shift					varchar(3)												,
	contractor_ix		numeric(18,0)											,
	location_ix			numeric(18,0)											,
	act_ix				numeric(18,0)											,
	lab_type				varchar(3)												,
	rate_basis			varchar(3)												,
	contr_rt_ix			numeric(18,0)											,
	rate					numeric(12,2)											,
	qty					numeric(12,2)											,
	qty_rate_amt		numeric(12,2)											,
	lab_nos				numeric(6,2)											,
	day_rate_amt		numeric(12,2)											,
	ot_rate				numeric(12,2)											,
	ot_hrs				numeric(12,2)											,
	ot_rate_amt			numeric(12,2)											,
	tot_amt				numeric(12,2)											,
	remarks				varchar(200)											,	
	primary key (daily_lab_wkg_ix)			
);

grant all on min.tr_daily_lab_wkg	to min_user		;	



//Despatch From Plant

drop table	min.tr_agg_mix_issu		;

create table	min.tr_agg_mix_issu						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	agg_mix_issu_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	plant_ix				numeric(18,0)											,
	act_ix				numeric(18,0)											,
	equip_ix				numeric(18,0)											,
	doc_date				date														,
	agg_mix_ix			numeric(18,0)											,
	qnty					numeric(12,2)											,
	chainage_fr			varchar(20)												,
	chainage_to			varchar(20)												,
	location				varchar(20)												,		
	col_1_item_ix		numeric(18,0)											,
	col_1_qnty_rt		numeric(12,2)											,
	col_1_qnty			numeric(12,2)											,
	col_2_item_ix		numeric(18,0)											,
	col_2_qnty_rt		numeric(12,2)											,
	col_2_qnty			numeric(12,2)											,
	col_3_item_ix		numeric(18,0)											,
	col_3_qnty_rt		numeric(12,2)											,
	col_3_qnty			numeric(12,2)											,
	col_4_item_ix		numeric(18,0)											,
	col_4_qnty_rt		numeric(12,2)											,
	col_4_qnty			numeric(12,2)											,
	col_5_item_ix		numeric(18,0)											,
	col_5_qnty_rt		numeric(12,2)											,
	col_5_qnty			numeric(12,2)											,
	col_6_item_ix		numeric(18,0)											,
	col_6_qnty_rt		numeric(12,2)											,
	col_6_qnty			numeric(12,2)											,
	notes					varchar(200)											,		
	primary key (agg_mix_issu_ix)			
);

grant all on min.tr_agg_mix_issu	to min_user		;	



//Equipment K.M. Reading Entry  

drop table	min.tr_equip_km_read		;

create table	min.tr_equip_km_read						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	equip_km_read_ix	numeric(18,0)	not null								,
	equip_ix				numeric(18,0)											,
	hrs_trp				varchar(3)												,
	read_date			date														,
	unit_read			numeric(12,2)											,
	prv_read_date		date														,
	prv_unit_read		numeric(12,2)											,
	unit_diff			numeric(12,2)											,
	notes					varchar(200)											,
	primary key (equip_km_read_ix)			
);

grant all on min.tr_equip_km_read	to min_user		;	



//Budgeted Equipment Expenses Generation

drop table	min.ti_equip_exp_gen		;

create table	min.ti_equip_exp_gen						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	equip_exp_gen_ix	numeric(18,0)	not null								,
	equip_ix				numeric(18,0)											,
	gen_date				date														,
	hrs_trips			varchar(3)												,
	tot_hrs_trips		numeric(12,2)											,
	stor_per_unit		numeric(12,2)											,
	tot_stor_amt		numeric(12,2)											,
	fuel_per_unit_q	numeric(12,2)											,
	tot_fuel_q			numeric(12,2)											,
	fuel_rate			numeric(12,2)											,
	tot_fuel_amt		numeric(12,2)											,
	lub_perc				numeric(12,2)											,
	tot_lub_amt			numeric(12,2)											,
	rep_per_unit		numeric(12,2)											,
	tot_rep_amt			numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (equip_exp_gen_ix)			
);

grant all on min.ti_equip_exp_gen	to min_user		;	



//Budgeted Activity Expenses Generation

drop table	min.ti_act_exp_gen		;

create table	min.ti_act_exp_gen						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_exp_gen_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	gen_date				date														,
	act_ix				numeric(18,0)											,
	act_compl_qnty		numeric(12,2)											,
	item_ix				numeric(18,0)											,
	item_qnty_reqd		numeric(12,4)											,
	item_qnty			numeric(12,4)											,
	item_rate			numeric(12,2)											,
	item_amt				numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (act_exp_gen_ix)			
);

grant all on min.ti_act_exp_gen	to min_user		;	



//foreign key

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_plant_fk (plant_ix)	
		references min.df_equip (equip_ix)			
			on delete restrict	;

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_equip_fk (equip_ix)	
		references min.df_equip (equip_ix)			
			on delete restrict	;

alter table	 min.tr_agg_mix_issu	
	add foreign key agmxis_agmx_fk (agg_mix_ix)	
		references min.df_agg_mix (agg_mix_ix)			
			on delete restrict	;

alter table min.df_act_budg
    add foreign key actbudg_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.df_act_budg
    add foreign key actbudg_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.ti_equip_exp_gen
    add foreign key egen_equip_ix_fk (equip_ix)
       references min.df_equip (equip_ix)	
			on delete restrict	;	

alter table min.tr_equip_km_read
    add foreign key ekm_equip_ix_fk (equip_ix)
       references min.df_equip (equip_ix)	
			on delete restrict	;	

alter table min.ti_act_exp_gen
    add foreign key agen_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.ti_act_exp_gen
    add foreign key agen_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.ti_act_exp_gen
    add foreign key agen_it_ix_fk (item_ix)
       references min.df_item (item_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_contr_ix_fk (contractor_ix)
       references min.df_contractor (contractor_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_loc_ix_fk (location_ix)
       references min.df_location (location_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_contr_rt_ix_fk (contr_rt_ix)
       references min.df_contr_rt (contr_rt_ix)	
			on delete restrict	;	

