// //  Pathmaker : SQL's for Site Maintenance ( Only Master Tables)		// //

//	//	Latest Updation On : 11th September 2003									//	//



//Borrow Area Info.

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



//Contractor Info.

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



//Activity Group Info.

drop table	min.df_act_group	;

create table	min.df_act_group					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_group_ix		numeric(18,0)	not null								,
	act_group_cd		varchar(20)												,
	act_group_title	varchar(100)											,  
	print_pos			numeric(8,4)											,            
	notes					varchar(200)											,
	primary key (act_group_ix)			
);

grant all on min.df_act_group to min_user		;	

alter table		min.df_act_group	
	add unique	( act_group_cd )	;	



//Activity Info.

drop table	min.df_act	;

create table	min.df_act				
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_ix				numeric(18,0)	not null								,
	act_cd				varchar(20)												,
	act_title			varchar(100)											,              
	act_slno				varchar(20)												,
	act_group_ix		numeric(18,0)											,
	act_unit				varchar(20)												,
	act_cont_rt			numeric(12,2)											,
	act_sub_cont_rt	numeric(12,2)											,
	act_tot_qty			numeric(12,2)											,
	print_pos			numeric(8,4)											,
	notes					varchar(200)											,
	primary key (act_ix)															,
	foreign key act_gr_fk (act_group_ix) references min.df_act_group (act_group_ix)	
);

grant all on min.df_act to min_user	;	

alter table		min.df_act	
	add unique	( act_cd )	;	



//Companywise Activity B.O.Q. Info.

drop table	min.df_act_boq_hdr	;

create table	min.df_act_boq_hdr				
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_boq_hdr_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	notes					varchar(200)											,
	primary key (act_boq_hdr_ix)												,
	foreign key actboq_hdr_co_fk (co_ix) references min.df_co (co_ix)	
);

grant all on min.df_act_boq_hdr to min_user	;	


drop table	min.df_act_boq	;

create table	min.df_act_boq				
(	
	act_boq_hdr_ix		numeric(18,0)	not null								,
	act_boq_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	act_ix				numeric(18,0)											,
	act_cont_rt			numeric(12,2)											,
	act_sub_cont_rt	numeric(12,2)											,
	act_tot_qty			numeric(12,2)											,
	notes					varchar(200)											,
	co_ix					numeric(18,0)											,
	primary key (act_boq_ix)													,
	foreign key actboq_master_fk (act_boq_hdr_ix)	references min.df_act_boq_hdr (act_boq_hdr_ix)		,
	foreign key actboq_act_fk (act_ix)	references min.df_act (act_ix)											,
	foreign key actboq_co_fk (co_ix)	references min.df_co (co_ix)		
);

grant all on min.df_act_boq_hdr to min_user	;	



//Resource Type Info.

drop table	min.df_resou_type	;

create table	min.df_resou_type					
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	resou_type_ix				numeric(18,0)	not null								,
	resou_type_cd				varchar(20)		not null								,
	resou_type_title			varchar(100)											,        
 	unit_of_cap					varchar(20)												,     
	std_cap						numeric(12,2)											,
	notes							varchar(200)											,
	budg_stor_per_unit		numeric(12,2)											,
	budg_fuel_per_unit_q		numeric(12,2)											,
	budg_fuel_per_unit_r		numeric(12,2)											,
	budg_fuel_per_unit_v		numeric(12,2)											,
	budg_lub_per_unit			numeric(12,2)											,
	budg_rep_per_unit			numeric(12,2)											,
	budg_prsnl_per_unit		numeric(12,2)											,	
	hrs_trips					varchar(3)				
	primary key (resou_type_ix)			
);

grant all on min.df_resou_type to min_user		;	

alter table		min.df_resou_type	
	add unique	( resou_type_cd )	;	



//Equipment Info.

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

alter table		min.df_equip	
	add unique	( equip_cd )	;	

alter table	 min.df_equip
	add foreign key equip_resou_ty_fk (resou_type_ix)	
		references min.df_resou_type (resou_type_ix)			
			on delete restrict	;

alter table	 min.df_equip
	add foreign key equip_contractor_fk (contractor_ix)	
		references min.df_contractor (contractor_ix)			
			on delete restrict	;



//Location Info.

drop table	min.df_location_hdr		;

create table	min.df_location_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	location_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	notes					varchar(200)											,
	primary key (location_hdr_ix)												,	
	foreign key loc_hdr_co_fk (co_ix) references min.df_co (co_ix)	
);

grant all on min.df_location_hdr	to min_user		;	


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
	co_ix					numeric(18,0)											,
	location_hdr_ix	numeric(18,0)											,
	slno					numeric(05,0)											,
	primary key (location_ix)													,	
	foreign key loc_master_fk (location_hdr_ix)	references min.df_location_hdr (location_hdr_ix)		,
	foreign key loc_co_fk (co_ix)	references min.df_co (co_ix)		
);

grant all on min.df_location	to min_user		;	




//Locationwise Activity Budgeted Quantity Info.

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



//Resource Required Info.

drop table	min.df_resou_reqd_hdr	;

create table	min.df_resou_reqd_hdr					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	resou_reqd_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	act_ix				numeric(18,0)											,
	notes					varchar(200)											,
	primary key (resou_reqd_hdr_ix)											,	
	foreign key rr_hdr_co_fk (co_ix)	references min.df_co (co_ix)	,		
	foreign key rr_hdr_act_fk (act_ix)	references min.df_act (act_ix)			
);

grant all on min.df_resou_reqd_hdr to min_user		;	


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
	resou_reqd_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											,
	primary key (resou_reqd_ix)												,	
	foreign key rr_master_fk (resou_reqd_hdr_ix)	references min.df_resou_reqd_hdr (resou_reqd_hdr_ix)	,
	foreign key rr_co_fk (co_ix)	references min.df_co (co_ix)														,		
	foreign key rr_act_fk (act_ix)	references min.df_act (act_ix)												,		
	foreign key rr_resou_type_fk (resou_type_ix)	references min.df_resou_type (resou_type_ix)			
);

grant all on min.df_resou_reqd to min_user		;	



//Item Required Info.

drop table	min.df_item_reqd_hdr	;

create table	min.df_item_reqd_hdr					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_reqd_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	act_ix				numeric(18,0)											,
	notes					varchar(200)											,
	primary key (item_reqd_hdr_ix)											,
	foreign key ir_hdr_co_fk (co_ix)	references min.df_co (co_ix)	,		
	foreign key ir_hdr_act_fk (act_ix)	references min.df_act (act_ix)			
);

grant all on min.df_item_reqd_hdr to min_user		;	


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
	item_reqd_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											,
	primary key (item_reqd_ix)													,	
	foreign key ir_master_fk (item_reqd_hdr_ix)	references min.df_item_reqd_hdr (item_reqd_hdr_ix)	,
	foreign key ir_co_fk (co_ix)	references min.df_co (co_ix)													,		
	foreign key ir_act_fk (act_ix)	references min.df_act (act_ix)											,		
	foreign key ir_item_fk (item_ix)	references min.df_item (item_ix)			
);

grant all on min.df_item_reqd to min_user		;	



//Activity Working Budget Info.

drop table	min.df_act_budg_hdr		;

create table	min.df_act_budg_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	act_budg_hdr_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	budg_date			date														,
	notes					varchar(200)											,	
	primary key (act_budg_hdr_ix)												,	
	foreign key abh_co_ix_fk (co_ix) references min.df_co (co_ix)	
);

grant all on min.df_act_budg_hdr	to min_user		;	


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
	act_budg_hdr_ix	numeric(18,0)											,
	slno					numeric(18,0)											,
	primary key (act_budg_ix)													,	
	foreign key ab_master_fk (act_budg_hdr_ix) references min.df_act_budg_hdr (act_budg_hdr_ix)	,
	foreign key ab_co_ix_fk (co_ix) references min.df_co (co_ix)											,	
	foreign key ab_act_ix_fk (act_ix) references min.df_act (act_ix)	
);

grant all on min.df_act_budg	to min_user		;	



//Aggregate Mixture Info.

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
//////
//////alter table	 min.df_agg_mix_detl	
//////	add foreign key agmxd_agg_mix_fk (agg_mix_ix)	
//////		references min.df_agg_mix (agg_mix_ix)			
//////			on delete restrict	;
//////
//////alter table	 min.df_agg_mix_detl	
//////	add foreign key agmxd_item_fk (item_ix)	
//////		references min.df_item (item_ix)			
//////			on delete restrict	;



//Labour Contract Rate Info.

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
	co_ix					numeric(18,0)											,
	primary key (contr_rt_ix)													,	
	foreign key cr_contr_ix_fk (contractor_ix) references min.df_contractor (contractor_ix)	,	
	foreign key cr_loc_ix_fk (location_ix) references min.df_location (location_ix)				,
	foreign key cr_act_ix_fk (act_ix) references min.df_act (act_ix)									,
	foreign key cr_co_ix_fk (co_ix) references min.df_co (co_ix)										
);

grant all on min.df_contr_rt	to min_user		;	


//=======================================================

