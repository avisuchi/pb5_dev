// //  FLEET : Temporary Tables  // // 


drop table	min.tmp_item_issue	;

create table	min.tmp_item_issue	
(		
	session_id				numeric(18,0)			,
	tr_type					varchar(10)				,
	docno						varchar(50)				,
	docdt	    				date						,		
	vehicle_no				varchar(50)				,
	item_cd					varchar(50)				,	
	item_title				varchar(50)				,	
	vehicle_ix				numeric(18,0)			,
	item_ix					numeric(18,0)			,
	kms						numeric(18,2)			,		
	repair_kms				numeric(18,2)
 );

grant all on min.tmp_item_issue to min_user	;

create index "vh_item" 
	on "min"."tmp_item_issue" ("vehicle_ix","item_ix")	;

create index "vh_item_doc_dt" 
	on "min"."tmp_item_issue" ("vehicle_ix","item_ix","docdt")	;



drop table	min.tmp_driver_sal	;

create table	min.tmp_driver_sal
(	
	driver_ix				numeric(18,0)			,
	vehicle_ix				numeric(18,0)			,
	tot_salary				numeric(12,2) 			,
	session_id				numeric(18,0) 			
);

grant all on min.tmp_driver_sal to min_user	;



drop table	min.tmp_vehicle_bill	;

create table	min.tmp_vehicle_bill	
(	
	vehicle_ix				numeric(18,0)			,	
	bill_amt					numeric(12,2)			,	
	shortage_amt			numeric(12,2)			,		
	session_id				numeric(18,0)			
);

grant all on min.tmp_vehicle_bill to min_user	;



drop table min.tmp_vehirun;
create table min.tmp_vehirun 
(session_id 	numeric(18,0),
 ac_ix	numeric(18,0),
 amt	numeric(12,2),
 fa_ix	numeric(18,0),
 fa_detl_ix	numeric(18,0));

create index tmp_vehirun_i1 on min.tmp_vehirun ( fa_ix );

grant all on min.tmp_vehirun to min_user;

create index tmp_vehicle_bill_i1 on min.tmp_vehicle_bill( vehicle_ix );