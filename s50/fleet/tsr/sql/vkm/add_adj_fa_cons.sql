alter table min.tr_cons add (adj2_id numeric (18,0), adj3_id numeric (18,0), adj4_id numeric (18,0), fa3_ix numeric (18,0), fa4_ix numeric (18,0) );

alter table min.tr_cons add (foreign key fa3_ix_fk (fa3_ix)	references min.tr_fa (fa_ix));
alter table min.tr_cons add (foreign key fa4_ix_fk (fa4_ix)	references min.tr_fa (fa_ix));


alter table min.tr_cons add (contract_ix numeric (18,0));
alter table min.tr_cons add (foreign key contract_ix_fk (contract_ix)	references min.df_contract (contract_ix));


alter table min.df_contract add (ac_ix numeric (18,0));
alter table min.df_contract add (item_ix numeric (18,0));
alter table min.df_contract add (foreign key ac_ix_fk (ac_ix)	references min.df_ac (ac_ix));
alter table min.df_contract add (foreign key item_ix_fk (item_ix)	references min.df_item (item_ix));

alter table min.df_contract add (qty numeric (10,2),rate numeric (10,2),active_yn char(1));
alter table min.df_contract add (goods_rate numeric (10,2));

alter table min.df_contract add (route_ix numeric (18,0));
alter table min.df_contract add (foreign key route_ix_fk (route_ix)	references min.df_route (route_ix));


alter table min.df_contract add (goods_item_ix numeric (18,0));
alter table min.df_contract add (foreign key goods_item_ix_fk (goods_item_ix)	references min.df_item (item_ix));


//sale bill

alter table min.tr_sale add (route_ix numeric (18,0),
										contract_ix numeric (18,0));
alter table min.tr_sale add (foreign key route_ix_fk (route_ix)	references min.df_route (route_ix));
alter table min.tr_sale add (foreign key contract_ix_fk (contract_ix)	references min.df_contract (contract_ix));

alter table min.tr_sale add (tran_type char (1));
alter table min.tr_sale_detl add (cons_ix numeric (18,0));
alter table min.tr_sale_detl add (foreign key cons_ix_fk (cons_ix)	references min.tr_cons (cons_ix));

alter table min.tr_cons add (item_sale_detl_ix numeric (18,0), 
										goods_item_sale_detl_ix numeric (18,0), 
										out_veh_sale_detl_ix numeric (18,0), 
										supp_sale_detl_ix numeric (18,0) );



alter table min.tr_cons add (item_sale_ix numeric (18,0), 
										goods_item_sale_ix numeric (18,0), 
										out_veh_sale_ix numeric (18,0), 
										supp_sale_ix numeric (18,0) );




//Projection Details

//drop table	min.tr_projection	;

create table 	min.tr_projection
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	proj_ix				numeric(18,0)	not null								,
 	proj_no			varchar(20)												,
 	proj_dt			date														,
 	co_ix					numeric(18,0)											,
	tot_qnty					numeric(12,3)	not null											,
 	notes					varchar(500)											,
	primary key (proj_ix)														,		
	foreign key proj_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
);

grant all on min.tr_projection to min_user		;	


//drop table	min.tr_projection_detl	;

create table	min.tr_projection_detl	
(	
	proj_detl_ix		numeric(18,0)	not null								,
	proj_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	qnty					numeric(12,3)											,
	ac_ix					numeric(18,0)												,
	notes					varchar(500)											,
	primary key	(proj_detl_ix)												,
	foreign key proj_master_ix_fk (proj_ix)	references min.tr_projection (proj_ix)	,	
	foreign key proj_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)		
);   

grant all on min.tr_projection_detl to min_user		;	


// trip advance 18/12/2018

//drop table	min.df_trip_adv	;

create table 	min.df_trip_adv
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	adv_ix				numeric(18,0)	not null								,
	route_ix				numeric(18,0)	not null								,
	vehtype_ix			numeric(18,0)	not null								,
 	tot_adv_amt			numeric(12,2)	not null								,
 	adv_fr_dt			date				not null								,
	adv_to_dt			date														,
 	co_ix					numeric(18,0)	not null								,
	avg_hsd_pkm			numeric(12,3)	not null								,
	hsd_per_trip		numeric(12,2)	not null								,
 	notes					varchar(500)											,
	primary key (adv_ix)														,		
	foreign key adv_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key adv_route_ix_fk (route_ix)	references min.df_route (route_ix)	,
	foreign key adv_vehtype_ix_fk (vehtype_ix)	references min.df_vehtype (vehtype_ix)	,
);

grant all on min.df_trip_adv to min_user		;	



//drop table	min.df_trip_adv_detl	;

create table	min.df_trip_adv_detl	
(	
	adv_detl_ix		numeric(18,0)	not null								,
	adv_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	amt					numeric(12,2)	not null										,
	ac_ix					numeric(18,0)	not null												,
	notes					varchar(500)											,
	primary key	(adv_detl_ix)												,
	foreign key adv_master_ix_fk (adv_ix)	references min.df_trip_adv (adv_ix)	,	
	foreign key adv_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)		
);   

grant all on min.df_trip_adv_detl to min_user		;	



alter table min.tr_cons add (hsd_rt numeric (10,2));
alter table min.tr_driver add (ac_ix numeric (18,0));
alter table min.tr_driver add (foreign key ac_ix_fk (ac_ix)	references min.df_ac (ac_ix));


//  291218

alter table min.tr_purch_detl add (vehicle_ix numeric (18,0));
alter table min.tr_purch_detl add (foreign key veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix));

// 0901/2019

ALTER TABLE min.tr_issue add(fa_ix numeric (18,0)) ;
ALTER TABLE min.tr_issue add(adj_id numeric (18,0)) ;


ALTER TABLE min.tr_issue
	ADD FOREIGN KEY fa_ix (fa_ix) 
	REFERENCES min.tr_fa (fa_ix)
;
//
//09/02/19

alter table min.tr_fa_detl add (vehicle_ix numeric (18,0));
alter table min.tr_fa_detl add (foreign key veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix));

//13/02/19

alter table min.tr_sale add(bill_submit_dt date) ;

// 25/02/19

alter table min.tr_cons modify unloading_dt datetime ;
alter table min.tr_cons modify loading_dt datetime ;
alter table min.tr_cons add( rep_loading_dt datetime,rep_unloading_dt datetime) ;

// 23/3/2019
alter table min.tr_cons add( lupoint_ix numeric (18,0));
alter table min.tr_cons add (foreign key lupoint_ix_fk (lupoint_ix)	references min.df_lupoint (lupoint_ix));

// 21/05/2019  change windows to w_tr_tyre_dismount_2

alter table min.tr_tyre_dismount add(status varchar(50),
												 loc varchar(50),
												 position varchar(50));			
//03/07/2019

alter table min.tr_purch add (fa_dt date);
alter table min.tr_purch add (min_uid_fa	varchar(50)	);
update min.tr_purch 
set fa_dt = docdt
where fa_dt is null;
commit ;
alter table min.tr_purch modify fa_ix null ;

//27/07/19

alter table min.tr_purch_detl add (ok_km numeric (10,2),cmpl_dt date);
update min.tr_purch_detl
set ok_km = 0
where ok_km is null ;
commit ;
updaTE min.tr_purch
SET timestamp = DOCDT
WHERE timestamp IS NULL ; 

commit ;

/// 29/07/19


alter table min.tr_purch add(   min_udt 	datetime);
alter table min.tr_fa_z add(pay_due_dt date);

//28/08/2019

alter table min.tr_tyre_dismount add(tyre_mm numeric (10,2)  );			

//25/09/2019

alter table min.tr_cons add( actual_kms numeric (10,0), unload_transit_km numeric (10,0));
