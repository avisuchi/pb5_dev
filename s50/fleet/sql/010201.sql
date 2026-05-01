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