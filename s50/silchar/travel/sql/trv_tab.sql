// //  SQL's For Travel : Software for Passenger Transportation  // //

//	//	Latest Updation On : 24th Aug 2003



//Vehicle Type Information

drop table	min.df_veh_ty	;

create table	min.df_veh_ty					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ty_ix			numeric(18,0)	not null								,
	veh_ty_cd			varchar(20)												,
	veh_ty_title		varchar(100)											,  
	notes					varchar(500)											,
	primary key (veh_ty_ix)			
);

grant all on min.df_veh_ty to min_user		;	



//Vehicle Information

drop table	min.df_veh	;

create table	min.df_veh					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	veh_ix				numeric(18,0)	not null								,
	veh_cd				varchar(20)												,
	veh_title			varchar(100)											,  
	veh_ty_ix			numeric(18,0)											,
	hired_yn				varchar(1)												,
	veh_capacity		numeric(5,0)											,
	veh_ac_ix			numeric(18,0)											,
	notes					varchar(500)											,
	primary key (veh_ix)															,
	foreign key vh_ac_fk (veh_ac_ix)	references min.df_ac (ac_ix)	,				
	foreign key vh_vehty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)					
);

grant all on min.df_veh to min_user		;	



//City Info.

drop table	min.df_city	;

create table min.df_city
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	city_ix   			numeric(18,0)	not null								,
	city_cd   			varchar(20) 											,
	city_title			varchar(100)											,
	comm_ac_ix			numeric(18,0)											,
	inc_ac_ix			numeric(18,0)											,
	branch_yn			varchar(1) 												,
	notes					varchar(500) 											,
	primary key ( city_ix )														,
	foreign key city_comm_fk (comm_ac_ix)	references min.df_ac (ac_ix)		,			
	foreign key city_inc_fk (inc_ac_ix)	references min.df_ac (ac_ix)					
);

grant all on min.df_city to min_user ;



//Agent Info.

drop table	min.df_agent	;

create table	min.df_agent	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	agent_ix				numeric(18,0)	not null								,
 	agent_cd				varchar(20)												,
	agent_title			varchar(100)											,
	agent_addr			varchar(200)											,
	agent_ac_ix			numeric(18,0)											,
	city_ix   			numeric(18,0)											,
	notes					varchar(500)											,	
	primary key	( agent_ix )													,
	foreign key agt_ac_fk (agent_ac_ix)	references min.df_ac (ac_ix)			,		
	foreign key agt_city_fk (city_ix)	references min.df_city (city_ix)					
);	

grant all on min.df_agent to min_user		;	



//Route Information

drop table	min.df_route	;

create table min.df_route
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	route_ix   			numeric(18,0)	not null								,
	route_cd   			varchar(20) 											,
	route_title			varchar(100)											,
	fr_city_ix			numeric(18,0)											,
	to_city_ix			numeric(18,0)											,
	route_km				numeric(12,2)											,
	notes					varchar(500) 											,
	primary key ( route_ix )													,
	foreign key route_frcity_fk (fr_city_ix)	references min.df_city (city_ix)		,
	foreign key route_tocity_fk (to_city_ix)	references min.df_city (city_ix)		
);

grant all on min.df_route to min_user ;



//Income/Expenditure Information

drop table	min.df_inex	;

create table	min.df_inex					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	inex_ix				numeric(18,0)	not null								,
	inex_cd				varchar(20)												,
	inex_title			varchar(100)											,
	inex_ty				varchar(1)												, 
	inc_exp				varchar(1)												, 
	notes					varchar(500)											,
	primary key (inex_ix)			
);

grant all on min.df_inex to min_user		;	



//Rate Information

drop table	min.df_rate	;

create table	min.df_rate					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	rate_ix				numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	veh_ty_ix			numeric(18,0)											,
	route_ix				numeric(18,0)											,
	psn_fr_city_ix		numeric(18,0)											,
	psn_to_city_ix		numeric(18,0)											,
	rate_fr_date		date														,
	fare_amt				numeric(12,2)											,		
	br_comm				numeric(12,2)											,		
	agt_comm				numeric(12,2)											,		
  	veh_cr				numeric(12,2)											,		
	adv_fare				numeric(12,2)											,		
	adv_ac_ix			numeric(18,0)											,
	notes					varchar(500)											,
	primary key (rate_ix)														,	
	foreign key rt_co_fk (co_ix)	references min.df_co (co_ix)		,
	foreign key rt_vehty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)		,
	foreign key rt_route_fk (route_ix)	references min.df_route (route_ix)			,
	foreign key rt_frcity_fk (psn_fr_city_ix)	references min.df_city (city_ix)		,
	foreign key rt_tocity_fk (psn_to_city_ix)	references min.df_city (city_ix)		,	
	foreign key rt_advac_fk (adv_ac_ix)	references min.df_ac (ac_ix)					
);

grant all on min.df_rate to min_user		;	



//Trip Details

drop table	min.tr_trip	;

create table	min.tr_trip					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	trip_ix				numeric(18,0)	not null								,
	trip_id				numeric(12,0)	not null								,
	co_ix					numeric(18,0)											,
	route_ix				numeric(18,0)											,
	veh_ty_ix			numeric(18,0)											,
	veh_ix				numeric(18,0)											,
	journey_dt			date														,
	reporting_time		time														,
	departure_time		time														,
	notes					varchar(500)											,
	primary key (trip_ix)														,	
	foreign key tp_co_fk (co_ix)	references min.df_co (co_ix)		,
	foreign key tp_vehty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)		,
	foreign key tp_route_fk (route_ix)	references min.df_route (route_ix)			,
	foreign key tp_veh_fk (veh_ix)	references min.df_veh (veh_ix)					
);

grant all on min.tr_trip to min_user		;	



//Ticket Details	

drop table	min.tr_tkt	;

create table	min.tr_tkt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	tkt_ix				numeric(18,0)	not null								,
	tkt_no				varchar(20)												,
	tkt_dt				date														,
	co_ix					numeric(18,0)											,
	trip_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)	not null								,
	psn_title			varchar(100)											,
	psn_addr				varchar(200)											,
	psn_age				numeric(5,0)											,
	seat_no				numeric(5,0)											,
	journey_dt			date														,
	reporting_time		time														,
	departure_time		time														,
	route_ix				numeric(18,0)											,
	veh_ty_ix			numeric(18,0)											,
	veh_ix				numeric(18,0)											,
	rate_ix				numeric(18,0)											,
	psn_fr_city_ix		numeric(18,0)											,
	psn_to_city_ix		numeric(18,0)											,
	fare_amt				numeric(12,2)											,		
	br_comm				numeric(12,2)											,		
	agt_comm				numeric(12,2)											,		
	veh_cr				numeric(12,2)											,		
	narr					varchar(500)											,
 	agent_ix				numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	cash_ac_ix			numeric(18,0)											,
	agent_ac_ix			numeric(18,0)											,
	branch_ac_ix		numeric(18,0)											,
	veh_ac_ix			numeric(18,0)											,
	adv_ac_ix			numeric(18,0)											,
	adv_yn				varchar(1)												,
	canc_yn				varchar(1)												,
	canc_no				varchar(20)												,
	canc_dt				date														,
	canc_rate			numeric(12,2)											,		
	canc_chrg			numeric(12,2)											,		
	canc_br_comm		numeric(12,2)											,		
	canc_agt_comm		numeric(12,2)											,		
	canc_veh_cr			numeric(12,2)											,		
	refund_fa_ix		numeric(18,0)											,
	refund_pb_ix		numeric(18,0)											,
	refund_amt			numeric(12,2)											,		
	refund_br_comm		numeric(12,2)											,		
	refund_agt_comm	numeric(12,2)											,		
	refund_veh_cr		numeric(12,2)											,		
	refund_narr			varchar(500)											,
	notes					varchar(500)											,
	canc_chrg_ac_ix	numeric(18,0)											,
	primary key (tkt_ix)															,	
	foreign key tkt_co_fk (co_ix)	references min.df_co (co_ix)		,
	foreign key tkt_trip_fk (trip_ix)	references min.tr_trip (trip_ix)				,
	foreign key tkt_route_fk (route_ix)	references min.df_route (route_ix)			,
	foreign key tkt_vehty_fk (veh_ty_ix)	references min.df_veh_ty (veh_ty_ix)	,
	foreign key tkt_veh_fk (veh_ix)	references min.df_veh (veh_ix)					,
	foreign key tkt_rate_fk (rate_ix)	references min.df_rate (rate_ix)				,
	foreign key tkt_frcity_fk (psn_fr_city_ix)	references min.df_city (city_ix)	,
	foreign key tkt_tocity_fk (psn_to_city_ix)	references min.df_city (city_ix)	,
	foreign key tkt_agt_fk (agent_ix)	references min.df_agent (agent_ix)			
);

grant all on min.tr_tkt to min_user		;	

create unique index	tkt_no	
on	min.tr_tkt	(tkt_no);

create unique index	canc_no	
on	min.tr_tkt	(canc_no);






////-----------------------------------------------------------------
//
////Trip Expenses Details	
//
//drop table	min.tr_tripexp	;
//
//create table	min.tr_tripexp					
//(	
//	min_uid				varchar(50)		not null	default current user	,
//	min_mid				varchar(50)												,
//	min_stat				varchar(50)												,
//	tripexp_ix			numeric(18,0)	not null								,
//
//	trip_id				numeric(7,0)	not null								,
//	co_ix					numeric(18,0)											,
//	route_ix				numeric(18,0)											,
//	veh_ix				numeric(18,0)											,
//	tot_fare_amt		numeric(12,2)											,		
//	tot_br_commt		numeric(12,2)											,		
//	tot_agt_comm		numeric(12,2)											,		
//	tot_veh_cr			numeric(12,2)											,		
//	tot_adv_fare		numeric(12,2)											,		
//	notes					varchar(500)											,
//	primary key (trip_ix)			
//);
//
//grant all on min.tr_trip to min_user		;	
//
//
//drop table	min.tr_trip_detl	;
//
//create table	min.tr_trip_detl					
//(	
//	trip_detl_ix		numeric(18,0)	not null								,
//	trip_ix				numeric(18,0)											,
//	slno					numeric(5,0)											,
//	co_ix					numeric(18,0)											,
//	route_ix				numeric(18,0)											,
//	veh_ix				numeric(18,0)											,
//	booking_dt			date														,
//	journey_dt			date														,
//
//
//
//
//
//	primary key (trip_detl_ix)			
//);
//
//grant all on min.tr_trip_detl to min_user		;	
//
//
//
//
//
//
////----------------------------------------------------------------
//
//