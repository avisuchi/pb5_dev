drop table	min.df_act_group	;

create table	min.df_act_group					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_group_ix		numeric(18,0)	not null								,
	act_group_cd		varchar(20)		not null								,
	act_group_title	varchar(100)											,  
	print_pos			numeric(8,4)											,            
	notes					varchar(200)											,
	primary key (act_group_ix)			
);

grant all on min.df_act_group to min_user		;	


drop table	min.df_act	;

create table	min.df_act				
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_ix				numeric(18,0)	not null								,
	act_cd				varchar(20)		not null								,
	act_title			varchar(100)											,              
	act_slno				varchar(20)												,
	act_group_ix		numeric(18,0)											,
	act_unit				varchar(20)												,
	act_bgel_rt			numeric(12,2)											,
	act_ail_rt			numeric(12,2)											,
	act_tot_qty			numeric(12,2)											,
	print_pos			numeric(8,4)											,
	notes					varchar(200)											,
	primary key (act_ix)			
);

grant all on min.df_act to min_user	;	


drop table	min.df_resou_type	;

create table	min.df_resou_type					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	resou_type_ix		numeric(18,0)	not null								,
	resou_type_cd		varchar(20)		not null								,
	resou_type_title	varchar(100)											,        
 	unit_of_cap			varchar(20)												,     
	std_cap				numeric(12,2)											,
	notes					varchar(200)											,
	primary key (resou_type_ix)			
);

grant all on min.df_resou_type to min_user		;	


drop table	min.df_contractor	;

create table	min.df_contractor					
(	
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	contractor_ix			numeric(18,0)	not null								,
	contractor_cd			varchar(20)												,
	contractor_title		varchar(100)											,        
	contractor_addr		varchar(200)											,        
	notes						varchar(500)											,
	primary key (contractor_ix)			
);

grant all on min.df_contractor to min_user		;	


drop table	min.df_equip	;

create table	min.df_equip					
(	
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	equip_ix					numeric(18,0)	not null								,
	equip_cd					varchar(20)		not null								,
	equip_title				varchar(100)											,        
	resou_type_ix			numeric(18,0)											,
 	capacity					numeric(12,2)											,     
	perc_of_std_cap		numeric(12,2)											, 
	budg_stor_per_unit	numeric(12,2)											,
	budg_fuel_per_unit_q	numeric(12,2)											,
	budg_fuel_per_unit_r	numeric(12,2)											,
	budg_fuel_per_unit_v	numeric(12,2)											,
	budg_lub_per_unit		numeric(12,2)											,
	budg_rep_per_unit		numeric(12,2)											,
	budg_prsnl_per_unit	numeric(12,2)											,
	own_hired				varchar(3)												,
	hrs_trips				varchar(3)												,
	equip_type				varchar(3)												,
	notes						varchar(200)											,
	contractor_ix			numeric(18,0)											,
	primary key (equip_ix)			
);

grant all on min.df_equip to min_user		;	


drop table	min.df_resou_reqd	;

create table	min.df_resou_reqd					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	resou_reqd_ix		numeric(18,0)	not null								,
	act_ix				numeric(18,0)											,
	co_ix					numeric(18,0)											,
	resou_type_ix		numeric(18,0)											,
	qnty_reqd			numeric(12,2)											,
	notes					varchar(200)											,
	primary key (resou_reqd_ix)			
);

grant all on min.df_resou_reqd to min_user		;	


drop table	min.df_item_reqd	;

create table	min.df_item_reqd					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_reqd_ix		numeric(18,0)	not null								,
	act_ix				numeric(18,0)											,
	co_ix					numeric(18,0)											,
	item_ix				numeric(18,0)											,
	qnty_reqd			numeric(12,4)											,
	notes					varchar(200)											,
	primary key (item_reqd_ix)			
);

grant all on min.df_item_reqd to min_user		;	


drop table	min.df_schd	;

create table	min.df_schd					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	schd_ix				numeric(18,0)	not null								,
	act_ix				numeric(18,0)											,
	co_ix					numeric(18,0)											,
	chainage_fr			varchar(20)												,
	chainage_to			varchar(20)												,
	tgt_comm_dt			date														,
	tgt_compl_dt		date														,
	estmd_qnty			numeric(12,2)											,
	notes					varchar(200)											,
	primary key (schd_ix)			
);

grant all on min.df_schd to min_user		;	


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
	primary key (daily_wkg_ix)			
);

grant all on min.tr_daily_wkg	to min_user		;	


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
	primary key (act_compl_ix)			
);

grant all on min.tr_act_compl	to min_user		;	


drop table	min.df_agg_mix		;

create table	min.df_agg_mix						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	agg_mix_ix			numeric(18,0)	not null								,
	agg_mix_cd			varchar(20)												,
	agg_mix_title		varchar(100)											,
	agg_mix_uom			varchar(20)												,
	col_1_title			varchar(20)												,
	col_1_item_ix		numeric(18,0)											,
	col_1_qnty			numeric(12,2)											,
	col_1_perc			numeric(12,2)											,
	col_2_title			varchar(20)												,
	col_2_item_ix		numeric(18,0)											,
	col_2_qnty			numeric(12,2)											,
	col_2_perc			numeric(12,2)											,
	col_3_title			varchar(20)												,
	col_3_item_ix		numeric(18,0)											,
	col_3_qnty			numeric(12,2)											,
	col_3_perc			numeric(12,2)											,
	col_4_title			varchar(20)												,
	col_4_item_ix		numeric(18,0)											,
	col_4_qnty			numeric(12,2)											,
	col_4_perc			numeric(12,2)											,
	col_5_title			varchar(20)												,
	col_5_item_ix		numeric(18,0)											,
	col_5_qnty			numeric(12,2)											,
	col_5_perc			numeric(12,2)											,
	col_6_title			varchar(20)												,
	col_6_item_ix		numeric(18,0)											,
	col_6_qnty			numeric(12,2)											,
	col_6_perc			numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (agg_mix_ix)			
);

grant all on min.df_agg_mix	to min_user		;	


//////drop table	min.df_agg_mix_detl		;
//////
//////create table	min.df_agg_mix_detl						
//////(	
//////	agg_mix_detl_ix	numeric(18,0)	not null								,
//////	agg_mix_ix			numeric(18,0)	not null								,
//////	slno					numeric(5,0)											,
//////	item_ix				numeric(18,0)											,
//////	item_qnty			numeric(12,2)											,
//////	perc_per_unit		numeric(12,2)											,
//////	notes					varchar(200)											,		
//////	primary key (agg_mix_detl_ix)			
//////);
//////
//////grant all on min.df_agg_mix_detl	to min_user		;	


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


drop table	min.df_act_budg		;

create table	min.df_act_budg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_budg_ix			numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	budg_date			date														,
	act_ix				numeric(18,0)											,
	budg_qnty			numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (act_budg_ix)			
);

grant all on min.df_act_budg	to min_user		;	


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


drop table	min.df_item_gr		;

create table	min.df_item_gr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_gr_ix			numeric(18,0)	not null								,
	item_gr_cd			varchar(20)												,
	item_gr_title		varchar(100)											,
	notes					varchar(200)											,	
	primary key (item_gr_ix)			
);

grant all on min.df_item_gr	to min_user		;	


drop table	min.df_borr_area		;

create table	min.df_borr_area						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	borr_area_ix		numeric(18,0)	not null								,
	borr_area_cd		varchar(20)												,
	borr_area_title	varchar(100)											,
	notes					varchar(200)											,	
	primary key (borr_area_ix)			
);

grant all on min.df_borr_area	to min_user		;	


drop table	min.df_location		;

create table	min.df_location						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	location_ix			numeric(18,0)	not null								,
	location_cd			varchar(20)												,
	location_title		varchar(50)												,
	location_type		varchar(10)												,
	span					varchar(10)												,
	fr_km					numeric(8,3)											,	
	to_km					numeric(8,3)											,
	rs_ls					varchar(1)												,
	notes					varchar(200)											,
	primary key (location_ix)			
);

grant all on min.df_location	to min_user		;	


drop table	min.df_loc_act_budg		;

create table	min.df_loc_act_budg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	loc_act_budg_ix	numeric(18,0)	not null								,
	location_ix			numeric(18,0)											,
	act_ix				numeric(18,0)											,
	co_ix					numeric(18,0)											,
	qnty_reqd			numeric(12,2)											,
	notes					varchar(200)											,	
	primary key (loc_act_budg_ix)			
);

grant all on min.df_loc_act_budg	to min_user		;	


drop table	min.df_cost_budg		;

create table	min.df_cost_budg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cost_budg_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	budg_date			date														,
	cost_ix				numeric(18,0)											,
	budg_amt				numeric(12,2)											,
	cost_type			varchar(1)												,
	notes					varchar(200)											,	
	primary key (cost_budg_ix)			
);

grant all on min.df_cost_budg	to min_user		;	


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


drop table	min.df_contr_rt		;

create table	min.df_contr_rt						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	contr_rt_ix			numeric(18,0)	not null								,
	contractor_ix		numeric(18,0)											,
	location_ix			numeric(18,0)											,
	act_ix				numeric(18,0)											,
	lab_type				varchar(3)												,
	rate_basis			varchar(3)												,
	rate					numeric(12,2)											,
	ot_rate				numeric(12,2)											,
	remarks				varchar(200)											,	
	primary key (contr_rt_ix)			
);

grant all on min.df_contr_rt	to min_user		;	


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
	primary key (act_bill_ix)			
);

grant all on min.tr_act_bill	to min_user		;	



//made column unique 			

alter table		min.df_act_group	
	add unique	( act_group_cd )	;	

alter table		min.df_act	
	add unique	( act_cd )	;	

alter table		min.df_resou_type	
	add unique	( resou_type_cd )	;	

alter table		min.df_equip	
	add unique	( equip_cd )	;	


//foreign key

alter table	 min.df_act
	add foreign key act_gr_fk (act_group_ix)	
		references min.df_act_group (act_group_ix)			
			on delete restrict	;

alter table	 min.df_equip
	add foreign key equip_resou_ty_fk (resou_type_ix)	
		references min.df_resou_type (resou_type_ix)			
			on delete restrict	;

alter table	 min.df_equip
	add foreign key equip_contractor_fk (contractor_ix)	
		references min.df_contractor (contractor_ix)			
			on delete restrict	;

alter table	 min.df_resou_reqd
	add foreign key resou_reqd_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.df_resou_reqd
	add foreign key resou_reqd_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.df_resou_reqd
	add foreign key resou_reqd_resou_type_fk (resou_type_ix)	
		references min.df_resou_type (resou_type_ix)			
			on delete restrict	;

alter table	 min.df_item_reqd
	add foreign key item_reqd_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.df_item_reqd
	add foreign key item_reqd_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.df_item_reqd
	add foreign key item_reqd_item_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;	

alter table	 min.df_schd
	add foreign key schd_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.df_schd
	add foreign key schd_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.tr_daily_wkg	
	add foreign key dw_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_daily_wkg	
	add foreign key dw_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.tr_daily_wkg	
	add foreign key dw_equip_fk (equip_ix)	
		references min.df_equip (equip_ix)			
			on delete restrict	;

alter table	 min.tr_act_compl	
	add foreign key actcompl_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_act_compl	
	add foreign key actcompl_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

//////alter table	 min.df_agg_mix_detl	
//////	add foreign key agmxd_agg_mix_fk (agg_mix_ix)	
//////		references min.df_agg_mix (agg_mix_ix)			
//////			on delete restrict	;
//////
//////alter table	 min.df_agg_mix_detl	
//////	add foreign key agmxd_item_fk (item_ix)	
//////		references min.df_item (item_ix)			
//////			on delete restrict	;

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

alter table min.df_loc_act_budg
    add foreign key lab_loc_ix_fk (location_ix)
       references min.df_location (location_ix)	
			on delete restrict	;	

alter table min.df_loc_act_budg
    add foreign key lab_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.df_loc_act_budg
    add foreign key lab_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.df_cost_budg
    add foreign key costbudg_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.df_cost_budg
    add foreign key costbudg_cost_ix_fk (cost_ix)
       references min.df_cost (cost_ix)	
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

alter table min.df_contr_rt
    add foreign key cr_contr_ix_fk (contractor_ix)
       references min.df_contractor (contractor_ix)	
			on delete restrict	;	

alter table min.df_contr_rt
    add foreign key cr_loc_ix_fk (location_ix)
       references min.df_location (location_ix)	
			on delete restrict	;	

alter table min.df_contr_rt
    add foreign key cr_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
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

alter table	 min.tr_act_bill	
	add foreign key actbill_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_act_bill	
	add foreign key actbill_act_fk (act_ix)	
		references min.df_act (act_ix)			
			on delete restrict	;

alter table	 min.tr_act_bill	
	add foreign key actbill_loc_fk (location_ix)	
		references min.df_location (location_ix)			
			on delete restrict	;

