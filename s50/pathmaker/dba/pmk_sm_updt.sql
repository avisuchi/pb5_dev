// //  Pathmaker : SQL's for Site Maintenance ( UPDATE )	// //

//	//	Latest Updation On : 11th September 2003				//	//



//////	11th Sep 2003	


////Companywise Activity B.O.Q. Info.
//
//drop table	min.df_act_boq_hdr	;
//
//create table	min.df_act_boq_hdr				
//(	
//	min_uid				varchar(50)		not null	default current user	,
//	min_mid				varchar(50)												,
//	min_stat				varchar(50)												,
//	act_boq_hdr_ix		numeric(18,0)	not null								,
//	co_ix					numeric(18,0)											,
//	notes					varchar(200)											,
//	primary key (act_boq_hdr_ix)												,
//	foreign key actboq_hdr_co_fk (co_ix) references min.df_co (co_ix)	
//);
//
//grant all on min.df_act_boq_hdr to min_user	;	
//
//
//drop table	min.df_act_boq	;
//
//create table	min.df_act_boq				
//(	
//	act_boq_hdr_ix		numeric(18,0)	not null								,
//	act_boq_ix			numeric(18,0)	not null								,
//	slno					numeric(5,0)											,
//	act_ix				numeric(18,0)											,
//	act_cont_rt			numeric(12,2)											,
//	act_sub_cont_rt	numeric(12,2)											,
//	act_tot_qty			numeric(12,2)											,
//	notes					varchar(200)											,
//	co_ix					numeric(18,0)											,
//	primary key (act_boq_ix)													,
//	foreign key actboq_master_fk (act_boq_hdr_ix)	references min.df_act_boq_hdr (act_boq_hdr_ix)		,
//	foreign key actboq_act_fk (act_ix)	references min.df_act (act_ix)											,
//	foreign key actboq_co_fk (co_ix)	references min.df_co (co_ix)		
//);
//
//grant all on min.df_act_boq_hdr to min_user	;	
//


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


alter table	min.df_location		
add	
(	
	co_ix					numeric(18,0)											,
	location_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.df_location
	add foreign key loc_master_fk (location_hdr_ix)	
		references min.df_location_hdr (location_hdr_ix)	
;

alter table min.df_location
	add foreign key loc_co_fk (co_ix)	
		references min.df_co (co_ix)			
;

update	min.df_location, min.df_location_hdr		
set		min.df_location.location_hdr_ix = min.df_location_hdr.location_hdr_ix,
			min.df_location.co_ix = min.df_location_hdr.co_ix	
;

commit	;	



//////	12th Sep 2003	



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


alter table	min.df_resou_reqd		
add	
(	
	resou_reqd_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.df_resou_reqd
	add foreign key rr_master_fk (resou_reqd_hdr_ix)	
		references min.df_resou_reqd_hdr (resou_reqd_hdr_ix)	
;

update	min.df_resou_reqd, min.df_resou_reqd_hdr		
set		min.df_resou_reqd.resou_reqd_hdr_ix = min.df_resou_reqd_hdr.resou_reqd_hdr_ix	
where		min.df_resou_reqd.co_ix = min.df_resou_reqd_hdr.co_ix	
and		min.df_resou_reqd.act_ix = min.df_resou_reqd_hdr.act_ix	
;

commit	;	

delete	
from		min.df_resou_reqd_hdr		
from		min.df_resou_reqd_hdr	rrh
where		not exists (	select	null	
								from		min.df_resou_reqd		rr	
								where		(rr.resou_reqd_hdr_ix = rrh.resou_reqd_hdr_ix )
							)	
;

commit	;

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


alter table	min.df_item_reqd		
add	
(	
	item_reqd_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.df_item_reqd
	add foreign key ir_master_fk (item_reqd_hdr_ix)	
		references min.df_item_reqd_hdr (item_reqd_hdr_ix)	
;

update	min.df_item_reqd, min.df_item_reqd_hdr		
set		min.df_item_reqd.item_reqd_hdr_ix = min.df_item_reqd_hdr.item_reqd_hdr_ix	
;

commit	;	



//Labour Contract Rate Info.	

alter table	min.df_contr_rt		
add	
(	
	co_ix					numeric(18,0)											
);		

alter table min.df_contr_rt
	add foreign key cr_co_ix_fk (co_ix)	
		references min.df_co (co_ix)			
;



//////	13th Sep 2003	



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

alter table	min.df_act_budg		
add	
(	
	act_budg_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.df_act_budg
	add foreign key ab_master_fk (act_budg_hdr_ix)	
		references min.df_act_budg_hdr (act_budg_hdr_ix)	
;


update	min.df_act_budg, min.df_act_budg_hdr		
set		min.df_act_budg.act_budg_hdr_ix = min.df_act_budg_hdr.act_budg_hdr_ix	
;

commit	;	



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

alter table	min.tr_act_compl		
add	
(	
	act_compl_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.tr_act_compl
	add foreign key actcompl_master_fk (act_compl_hdr_ix)	
		references min.tr_act_compl_hdr (act_compl_hdr_ix)	
;


update	min.tr_act_compl, min.tr_act_compl_hdr		
set		min.tr_act_compl.act_compl_hdr_ix = min.tr_act_compl_hdr.act_compl_hdr_ix	
where		min.tr_act_compl.co_ix = min.tr_act_compl_hdr.co_ix	
and		min.tr_act_compl.compl_date = min.tr_act_compl_hdr.compl_date		
;

commit	;	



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

alter table	min.tr_act_bill		
add	
(	
	act_bill_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.tr_act_bill
	add foreign key actbill_master_fk (act_bill_hdr_ix)	
		references min.tr_act_bill_hdr (act_bill_hdr_ix)	
;


//Activity Information

alter table	min.df_act		
add	
(	
	co_ix					numeric(18,0)											
);		

alter table min.df_act
	add foreign key act_co_fk (co_ix)	
		references min.df_co (co_ix)			
;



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


alter table	min.tr_daily_wkg		
add	
(	
	daily_wkg_hdr_ix	numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.tr_daily_wkg
	add foreign key dw_master_fk (daily_wkg_hdr_ix)	
		references min.tr_daily_wkg_hdr (daily_wkg_hdr_ix)	
;

update	min.tr_daily_wkg, min.tr_daily_wkg_hdr		
set		min.tr_daily_wkg.daily_wkg_hdr_ix = min.tr_daily_wkg_hdr.daily_wkg_hdr_ix	
where		min.tr_daily_wkg.co_ix = min.tr_daily_wkg_hdr.co_ix	
and		min.tr_daily_wkg.doc_date = min.tr_daily_wkg_hdr.doc_date		
;

commit	;	






//==============================



