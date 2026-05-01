// Columns To Be Added
// ===================


//alter table	min.df_resou_type	
//add	
//(	
//	budg_stor_per_unit		numeric(12,2)		,
//	budg_fuel_per_unit_q		numeric(12,2)		,
//	budg_fuel_per_unit_r		numeric(12,2)		,
//	budg_fuel_per_unit_v		numeric(12,2)		,
//	budg_lub_per_unit			numeric(12,2)		,
//	budg_rep_per_unit			numeric(12,2)		,
//	budg_prsnl_per_unit		numeric(12,2)		,	
//	hrs_trips					varchar(3)				
//);		


//18th may 2001

alter table	min.tr_fa_detl	
add	
(	
	fa_date				date					,			
	ref_no				varchar(30)			,
	co_ix					numeric(18,0)		,
	pb_ix					numeric(18,0)		,
	acyear_ix			numeric(18,0)		,
	equip_ix				numeric(18,0)		,
	act_ix				numeric(18,0)		
);
